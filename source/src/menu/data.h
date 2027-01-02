// ============================================================================
//  Variables and tables of the menu itself, by the subject that uses them most.
//  What they hold at the start stands in exact/menu/data*.s and in assets/menu.
// ============================================================================
#pragma once
#include "decompiled.h"

// ---- Animations ----
extern uint8 loc_3B9A0;
extern uint8 loc_50998;
extern uint8 loc_51BD4;
extern uint8 loc_68F58;
extern uint8 loc_720D8;
extern uint8 data_223360[4352];
extern uint8 data_224e20;
extern uint8 animations_data_2251b0;
extern int128 block_240d20;
extern int128 animations_block_240e10;
extern int128 block_2412a0;
extern int128 block_2413b0;
extern int128 block_2414b0;
extern uint32 animations_data_2415a0[4];
extern int128 animations_block_2415f0;
extern int128 block_241970;
extern int128 animations_block_241eb0;
extern uint8 animations_data_243698;
extern Vec256 animations_block_2454a0;
extern char * aAnimClipXNotIn;
extern char * aAnimSPoptypeDE;
extern char * aPlayerAnimsWal;
extern char * aPlayerAnimsWal_0;
extern char * aOutfitUnavaila;
extern char * aAnimSC9XQueued;
extern char * aAnimDictXLoade;
extern char * aFlipPoseUBodyF;
extern char * aAnimalAttackEn;
extern char * aAnimTargetsKin;
extern char * aAnimTargetsIns;
extern char * aAnimTargetsKin_0;
extern char * aPeeAtPosition;
extern char * aSyncNowPickThe;
extern char * aAnimation;
extern char * aPlayerAnimsPed;
extern char * aNoControl_0;
extern char * aDanceFlipOrPro;
extern char * aAnimationNotFo;
extern char * aNotNowOnFootSt;
extern char * aAnimSEventsDMa;
extern char * aAnimPairDXPlay;
extern char * aAnimStopXXOnD;
extern char * aAutoDodgeClipS;
extern char * aAnimReqDictXCl;
extern char * aAnimTargetsGua;
extern char * aLeftStickZipUp;
extern char * aWalkCopyOffPed;
extern char * aR46bAnimDParke;
extern char * aBpRowsRemovedF;
extern char * aJasonOnlySwitc_0;
extern char * aBpSOnPedXDClip;
extern uint32 animations_data_265830[36];
extern uint8 animations_data_2658c0;
extern uint8 animations_data_265a44;
extern uint8 animations_data_265b70;
extern uint8 animations_data_265bf4[28];
extern uint8 data_265c90[600];
extern uint8 animations_data_2727e0;
extern uint32 data_273090[4828];
extern uint32 data_279cb0[48];
extern uint8 data_27b650;
extern uint32 animations_data_27c870[96];
extern uint16 data_280980[1616];
extern int animations_int_2c900c;
extern int int_2c9010;
extern int int_2c901c;
extern int int_2c9020;
extern int animations_int_2c9054;
extern int int_2c9198;
extern int int_2c919c;
extern int int_2c91a0;
extern int int_2c94a0;
extern int int_2c94a4;
extern int64 long_2c94a8;
extern int16 animations_short_2c94b0;
extern int int_2c94b4;
extern int animations_int_2c94b8;
extern int animations_int_2c99c0;
extern int int_2c99c4;
extern int int_2c99d0;
extern int ped_pose_write_index;  // buffer index of ped poses being written
extern int int_2ca894;
extern int animations_int_2cb160;
extern int animations_int_2cb164;
extern int int_2cb3b4;
extern int active_pose_ped_count;  // count of ped pose entries used this frame
extern int64 long_2cd4c8;
extern int64 long_2cd4d0;
extern int ped_pose_frame_counter;  // frame counter of the ped pose update
extern int animations_int_2cd4e4;
extern int animations_int_2cd4e8;
extern int ped_pose_publish_counter;  // second counter used to expire pose entries
extern int animations_int_2cd4f0;
extern int animations_int_2cd4f8;
extern int animations_int_2cd4fc;
extern int animations_int_2cd500;
extern int animations_int_2cd504;
extern int animations_int_2cd508;
extern int int_2cd50c;
extern int animations_int_2cd514;
extern int64 remote_pose_apply_callback;  // function set to apply poses of remote peds
extern int64 dive_pose_entity_matrix;  // address inside the matrix of the diving body
extern int64 long_2cd9d4;
extern int int_2cd9dc;
extern int dive_pose_blend;  // float blend of the dive pose
extern int int_2cd9e4;
extern int movement_int_2cd9e8;
extern int int_2cd9ec;
extern int animations_int_2cd9f0;
extern int128 block_2cda00;
extern uint8 animations_data_2cda98;
extern int64 animations_long_2cdaa0;
extern int16 animations_short_2cdaa8;
extern int128 dive_target_position;  // vector saved for posing the dive
extern int int_2cdae0;
extern Vec256 block_2cdb10;
extern int128 dive_start_rotation;  // rotation reset when a dive starts
extern int64 dive_pose_state[];  // block holding the skeleton and bone data of a dive
extern int body_pose_apply_count;  // counter reset when the body bone table is built
extern int int_2cdb64;
extern int int_2cdb68;
extern int128 body_pose_blend_weights;  // blend floats used to turn bones
extern int128 block_2cdb80;
extern int128 block_2cdb90;
extern int128 block_2cdba0;
extern int128 block_2cdbc0;
extern int128 block_2cdbe0;
extern int64 long_2cdc00;
extern int16 root_bone_index;  // bone index used for parent transforms, -1 if none
extern Vec256 body_bone_indices;  // table of body bone indices
extern Vec256 animations_data_2cdc2a;
extern int16 animations_short_2cdc42;
extern uint128 animations_block_2cdc4a;
extern Vec256 animations_data_2cdc5a;
extern char animations_byte_2cdc96;
extern char animations_byte_2cdc97;
extern char animations_byte_2cdc98;
extern int128 body_base_rotation;  // quaternion applied when posing the body
extern int64 flip_pose_data[];  // skeleton and saved cloth vertices of the flip pose
extern int64 flip_rotation_values;  // two floats of the flip rotation target
extern int flip_pose_weight;  // float strength of the flip pose
extern int int_2ce064;
extern int animations_int_2ce068;
extern int cloth_save_ring_index;  // next of 128 slots for turned cloth vertices
extern int64 flip_frame_counts;  // body and cloth frames turned by the flip pose
extern int flip_hip_frame_count;  // frames turned about the hips
extern int32 animations_data_2ce888[3];
extern int animations_int_2ce894;
extern int animations_int_2ce8a0;
extern int animations_int_2ce8a4;
extern int animations_int_2ce8a8;
extern int animations_int_2ce8ac;
extern int animations_int_2ce8b4;
extern int128 walk_style_source_ped;  // handle of the ped whose walk is copied
extern int copied_walk_anim_set;  // animation set of the copied walk style
extern int int_2ceae8;
extern int walk_copy_scheduled_value;  // pending walk copy update, 0 when none
extern int int_2ceaf0;
extern int16 walk_copy_state_bytes;  // two switches of the copied walk style
extern char is_walk_copy_requested;  // whether a walk style copy is wanted
extern int animations_int_2ceda0;
extern int animations_int_2ceda4;
extern int animations_int_2ceda8;
extern int int_2d0db0[];
extern int animations_int_2d0db8;
extern int animations_int_2d0dbc;
extern int animations_int_2d0dd0;
extern int animations_int_2d0dd4;
extern int animations_int_2d0ddc;
extern uint8 animations_data_2d1010;
extern int animations_int_2d1018;
extern int animations_int_2d101c;
extern char animations_byte_2d1025;
extern char animations_byte_2d10bd;
extern int int_2d1184;
extern int int_2d1188;
extern int64 pose_rate_last_time;  // time of the last measure in the pose update
extern int int_2d139c;
extern int playing_emote_number;  // one based number of the emote playing
extern int animations_int_2d13a4;
extern int128 emote_clock_start;  // time value checked for a one second span
extern int64 long_2d1440;
extern int int_2d1450;
extern int int_2d1454;
extern int animations_int_2d1458;
extern int int_2d145c;
extern int int_2d1460;
extern int int_2d1464;
extern int int_2d1468;
extern int64 animated_ped_object;  // ped the pose was last prepared for
extern int64 animations_long_2d1480;
extern int64 animations_long_2d1488;
extern int animated_ped_model;  // model value of the ped being animated
extern int animated_ped_emote_index;  // emote index the ped pose was prepared for
extern int animations_int_2d1498;
extern int is_model_group_preview_on;  // switch set while previewing a model group
extern int pending_preview_item;  // item chosen for preview from the menu
extern int animations_int_2d1988;
extern int animations_int_2d198c;
extern int remote_car_rotation_percent;  // setting that turns predicted remote car motion
extern int64 long_2e2560;
extern int64 overridden_anim_ped;  // ped whose animation part is overridden
extern int64 long_2e2570;
extern int64 override_anim_value;  // value written into the animation part
extern int64 replaced_anim_value;  // value the override replaced
extern uint64 * override_ped_handle;  // handle of the ped with the override
extern int64 walk_override_ped_handle;  // handle of the player with a walk style override
extern int walk_override_anim_set;  // walk animation set applied
extern int walk_override_setting;  // walk style override choice
extern int animation_target_limit;  // number of peds for animations, up to 50
extern int is_apply_to_all_peds;  // switch that applies actions to nearby peds
extern int128 animation_request_state;  // state of the running animation request
extern int64 animated_spooner_ped_mask;  // bits of spooner peds playing animations
extern int64 playing_animation_key;  // id of the animation requested
extern int previous_animation_id;  // animation id compared when stopping
extern int128 block_2e2d68;
extern int is_animation_requested;  // set while an animation was asked for
extern int animations_int_2e2d84;
extern int animations_int_2e2d88;
extern int animation_primary_id;  // first value of the animation request
extern int animation_secondary_id;  // second value of the animation request
extern int paired_animation_index;  // one based paired animation, 0 for none
extern int int_2e2da8;
extern int int_2e2dac;
extern int64 long_2e2db8;
extern int animation_request_kind;  // kind value of the animation request
extern int animation_loop_option;  // option value of the animation request
extern int64 animation_target_selection;  // target number for applying animations
extern int animation_play_variant;  // variant 1 to 4 of the animation being played
extern int int_2e2dd4;
extern int animation_run_stage;  // stage of running animations, 0 when stopped
extern int64 animated_ped_handles;  // handles of peds playing menu animations
extern uint8 animation_status_names;  // 30 byte animation name strings
extern char parked_animation_group_id;  // group number given to parked animations
extern int64 parked_animation_list;  // parked animations, 64 bytes each
extern int parked_animation_count;  // number of parked animations
extern int has_parked_animations_changed;  // set when the parked list changes
extern int64 animation_row_flags;  // 32 byte records marking animation entries
extern uint8 animations_data_2e2e7c;
extern int animal_attack_state;  // stage of the animal attack
extern int animal_attack_type;  // row index of the running animal attack
extern int animal_attack_started_at;  // frame count when animal attack began
extern int128 animal_attacker_ped;  // ped handle of the attacking animal
extern uint8 animations_data_2ee928;
extern int animations_int_2ee930;
extern int animations_int_2ee934;
extern int animations_int_2ee93c;
extern int animations_int_2ee940;
extern int animations_int_2ee948;
extern int64 animations_long_2ee94c;
extern int64 animations_long_2ee960;
extern int64 animations_long_2ee968;
extern int animations_int_2ee978;
extern int64 body_prop_effect_handle;  // handle removed with body prop rows
extern int128 body_prop_ped;  // ped handle of the body prop animation
extern int128 block_2eef40;
extern int int_2eef50;
extern int int_2eef54;
extern int body_prop_started_at;  // clock value saved when animation starts
extern int body_prop_request_id;  // id matched against a shared request
extern int int_2eef60;
extern int64 long_2eef64;
extern int is_body_prop_active;  // marks the body prop animation running
extern int int_2eef70;
extern int int_2eef78;
extern int64 body_prop_slots;  // pointer to entries with handle and timestamp
extern int pee_step_started_at;  // clock value of the current pee step
extern int animations_int_2eefb4;
extern int16 pee_action_stage;  // stage byte of the pee action
extern char animations_byte_2ef01b;
extern int int_2ef03c;
extern int int_2f1abc;
extern int int_2f1ac0;
extern int int_2f1ac4;
extern uint8 animations_data_2f1b40;
extern int animations_int_2f1b60;
extern int64 long_2f1bf8;  // nonzero blocks actions during a scripted pose
extern int int_2f1c00;
extern int animations_int_2f1eac;
extern int animation_flag_choice;  // animation option passed to play requests
extern int animation_option_second;  // second option passed to play requests
extern int int_2f2fa4;
extern int animations_int_2f37a4;
extern int64 long_2f37a8;

// ---- Bank And Items ----
extern char * aCouldNotPlaceI;
extern char * aTheGameHasNoWo;
extern char * aBankDOfXFromBo;
extern char * aConsDropXS;
extern char * aNoWorldForm;
extern char * aSpawnerGaveUpS;
extern int int_2edb8c;
extern uint8 money_transfer_result;  // buffer passed to the money transfer call
extern int64 bank_and_items_long_2edd60;
extern int64 bank_and_items_long_2edd68;
extern int bank_and_items_int_2edd70;

// ---- Bodyguards ----
extern uint64 bodyguards_data_224ba0[60];
extern uint8 bodyguards_data_2406f0;
extern uint8 data_2447e8[8];
extern Vec256 bodyguards_block_244980;
extern Vec256 bodyguards_block_245080;
extern char * aConvoyCarsCars;
extern char * aATrailerIsCoup;
extern char * aThrownAway;
extern char * aTowingGetInThe;
extern char * aNoCarSavedInTh;
extern char * aASpawnIsOnItsW;
extern char * aYourCarJoinsTh;
extern char * aThatStands;
extern char * aNotAllowedInAV;
extern char * aSpawnQueueBusy;
extern char * aLeftToHim;
extern char * aNoEmptyCarWith;
extern char * aNoTowHitchHere;
extern char * aThisTrailerDoe;
extern char * aTheTowBarGaveT;
extern char * aAlreadySpawnin;
extern char * aNoTrailerOnThi;
extern char * aGetIntoTheLead;
extern char * aTheConvoyCarCo;
extern char aRunAwayWithMe[17];
extern char * aConvoyCarDWasD;
extern char * aR46bTowTowBarX;
extern char * aConvoyCompanio_0;
extern char * aTrailerCoupled;
extern char * aTrailerDetache;
extern char * aConvoyCarAdded;
extern char * aPed_1;
extern char * aModelDidNotLoa;
extern char * aGuardDInventor;
extern char * aConvoyCarDFail;
extern char * aPdSpawnGuardDN;
extern char * aR46bWalkStyleD;
extern char * aPdSpawnEndMade;
extern char * aR46bTowAttachX;
extern char * aPdSweepWhatDDe;
extern char * aAllBodyguards;
extern char * aGuardLookDOutf;
extern char * aTheConvoyIsFul;
extern char * aNoFreeTrailerW;
extern char * aR46bHoldGuardD;
extern char * aConvoyCompanio;
extern char * aConvoyCarDXFol;
extern char * aConvoyCarDSCar;
extern char * aBodyguard_0;
extern uint8 bodyguards_data_27145b[21];
extern uint64 data_279d70[8];
extern uint64 bodyguards_data_279df0[6];
extern uint32 bodyguards_data_279e20[20];
extern uint8 data_27c9f0[16];
extern uint8 * data_27d6f0;
extern int bodyguard_model_hash;  // model used for bodyguards
extern int bodyguard_formation_choice;  // choice of 1 to 5 for the bodyguards
extern int bodyguards_int_2cb0bc;
extern int bodyguards_int_2cb0c4;
extern int bodyguards_int_2cb0c8;
extern int bodyguards_int_2cb0cc;
extern int bodyguards_int_2cb0d0;
extern uint8 * bodyguards_data_2cb0e0;
extern uint8 bodyguards_data_2cb120;
extern uint8 bodyguards_data_2cb14f;
extern int marked_prop_count;  // count of marked peds at the front of the list
extern int64 bodyguard_handle_list;  // handles of bodyguards or spawned peds
extern int convoy_change_value;  // value compared to notice convoy changes
extern int128 follow_target_handle;  // handle the followers follow
extern uint8 protection_detail_members;  // table of guard peds swept and listed
extern uint8 bodyguards_data_2ee798;
extern int64 picked_guard_model;  // model received from the model picker
extern int guard_spawn_state;  // stage of spawning the protection detail
extern int guard_spawn_type;  // kind argument of the guard spawn
extern int is_guard_spawn_in_flight;  // nonzero while one guard spawn is unfinished
extern int spawned_guard_count;  // index of next guard, used for formation spacing
extern int guard_spawn_weapon_choice;  // value saved at start, used when finishing
extern int bodyguards_int_2ee9dc;
extern int64 bodyguards_long_2ee9e0;
extern int64 guard_model_hash;  // model hash of guards being spawned
extern int128 guard_model_request;  // streaming handle of the guard model
extern uint8 bodyguards_data_2eea00;
extern int bodyguards_int_2eeac0;
extern int convoy_spawn_request;  // value set by menu option for convoy
extern char bodyguards_byte_2eeac8;
extern int convoy_option_choice;  // value picked from a convoy menu option
extern int convoy_pending_car_slot;  // state and index of the car being spawned
extern int convoy_current_car_index;  // index of the convoy car record in work
extern int64 convoy_car_count;  // number of convoy cars spawned
extern int is_convoy_update_pending;  // byte-like flag set and tested in convoy update
extern int has_no_convoy_cars;  // set when the convoy car count is zero
extern int convoy_option_used_at;  // clock value saved on convoy option or update
extern int bodyguards_int_2eeaec;
extern int128 convoy_last_player_vehicle;  // vehicle handle compared with current vehicle
extern int128 bodyguards_block_2eeb00;
extern int128 convoy_extra_car;  // entity handle counted as an additional convoy car
extern uint8 convoy_car_records;  // 64-byte records of convoy cars and their entities
extern uint8 bodyguards_data_2eeb28;
extern uint8 bodyguards_data_2eeb60;
extern int convoy_last_menu_choice;  // saved copy of a menu choice to detect change
extern int convoy_follower_count;  // count used to divide the follow speed
extern int convoy_follow_speed;  // speed given to the follow task
extern int64 convoy_leader_trail;  // pointer to recorded trail points of the leader
extern int128 bodyguards_block_2eed40;
extern int128 bodyguards_block_2eed50;
extern int bodyguards_int_2eed60;
extern char convoy_trail_flag;  // byte state of convoy driving
extern char bodyguards_byte_2eed65;
extern int bodyguards_int_2eed68;
extern int bodyguards_int_2eed70;
extern Vec256 convoy_last_leader_pose;  // two vectors saved from the leader
extern int convoy_step_started_at;  // clock value saved in convoy update
extern int64 guard_list_rows;  // pointer to 88-byte guard list rows
extern int bodyguards_int_2eedb0;
extern int bodyguards_int_2eedb4;
extern int bodyguards_int_2eedb8;
extern int128 convoy_tracked_vehicle;  // entity handle checked for change in convoy
extern int bodyguards_int_2eedd0;
extern uint8 bodyguard_title_buffer;  // text buffer of bodyguard page title
extern uint8 bodyguards_data_2f6c78;
extern char * bodyguard_name_title;  // text returned as bodyguard page title

// ---- Camera ----
extern uint8 loc_68F50;
extern uint8 loc_107DA0;
extern uint8 loc_108AE4;
extern uint8 camera_pointer_2253f0;
extern int128 camera_block_240c90;
extern int128 online_players_block_241190;
extern int128 camera_block_2414f0;
extern int128 block_241800;
extern int128 camera_block_241c60;
extern float camera_data_2427a8[2];
extern uint32 camera_data_2434d8[2];
extern float camera_data_243710[2];
extern char * aWardrobeCamOnF;
extern char * aCamItsScriptEn;
extern char * aTheGameTookThe;
extern char aSeeThrough_0[12];
extern char aPortalViewOffU[41];
extern char * aThisSide;
extern char * aPortalViewDSSH;
extern char * aCamModeDGuardX;
extern uint8 camera_data_27cde0;
extern float camera_data_27cfd0[12];
extern float camera_data_27d000[12];
extern int camera_override_write_index;  // buffer index of the camera override being written
extern char left_stick_x;  // left stick horizontal byte of the pad, 128 at rest
extern char right_stick_x;  // right stick horizontal byte of the pad, 128 at rest
extern char right_stick_y;  // right stick vertical byte of the pad, 128 at rest
extern int int_2cb420;
extern int int_2cb424;
extern int camera_world_scale;  // float scale factor of the custom camera view
extern float * int_2cb42c;
extern int camera_step_setting;  // stepped camera setting, default 10
extern int128 camera_setting_floats;  // block of float camera settings
extern int64 long_2cb450;
extern int int_2cb458;
extern float * camera_data_2cb45c;
extern float * camera_data_2cb464;
extern int camera_frame_scale;  // float kept by custom camera and inverted in main tick
extern int64 camera_long_2cb470;
extern uint32 * camera_data_2cb478;
extern int camera_blend_end_factor;  // float factor of a camera blend, set to 1
extern int camera_blend_start_factor;  // float factor subtracted in a camera blend, set to 1
extern int camera_int_2cb4b0;
extern int camera_int_2cb4b4;
extern int free_camera_speed_level;  // level used when moving the free camera
extern char camera_byte_2cb4d0;
extern int camera_int_2cb4d4;
extern int camera_int_2cb4d8;
extern Vec256 block_2cd950;
extern uint8 data_2cd978;
extern int camera_int_2d0de0;
extern int camera_view_mode;  // number of the active camera view
extern int camera_view_setup_step;  // frames counted while the view is set up
extern int scripted_camera_index;  // index of a scripted camera being checked
extern int camera_int_2d7fbc;
extern int is_camera_focus_moved;  // whether the view moved the streaming focus
extern int64 free_camera_position_xy;  // x and y of the free camera
extern int64 camera_rotation_pitch_roll;  // two rotation values of the camera view
extern int camera_rotation_yaw;  // third rotation value of the camera view
extern int int_2d8010;
extern char sky_flight_target_status;  // state of the flight target being set
extern int sky_flight_descent_time;  // flight time at which the next part starts
extern int sky_camera_path_index;  // camera path used by the flight
extern int64 sky_flight_heading;  // heading used along the camera path
extern int64 long_2de7f0;
extern int int_2de7f8;
extern int portals_int_2f2050;
extern Vec256 camera_block_2f2060;
extern int camera_int_2f2080;
extern int camera_int_2f20b4;
extern char camera_byte_2f2111;
extern int camera_int_2f2114;
extern char byte_2f216d;
extern int camera_int_2f2170;
extern uint8 portal_view_spring_state;  // floats with positions and velocities for view
extern int portal_view_roll_amount;  // float value read by camera and pad hook
extern int64 (*long_2f3f48)(void);
extern int64 camera_smoothed_values;  // floats eased toward targets by a tenth
extern int int_2f3f58;
extern int camera_offset_setting;  // camera setting with default 0
extern int camera_percent_setting;  // camera setting in hundredths with default 0
extern int int_2f3f64;
extern int64 camera_long_2f3f68;
extern int int_2f3f70;
extern uint8 data_2f3f74;
extern uint8 data_2f3f80;
extern int64 camera_long_2f3f90;
extern int is_custom_camera_applied;  // set while the custom camera is running
extern int128 camera_block_2f3fd4;
extern int128 camera_block_2f3ff0;
extern int128 camera_block_2f400c;
extern int camera_int_2f401c;
extern int camera_int_2f4020;
extern int camera_minimum_clip_value;  // float raised to at least a fixed minimum
extern char camera_byte_2f4060;
extern int camera_int_2f43c4;
extern char byte_2f43c8;
extern char byte_2f43c9;
extern int camera_int_2f43cc;
extern int camera_subject_position[];  // 2d coordinates of the camera subject
extern int int_2f46e4;
extern int int_2f46ec;
extern int int_2f46f0;
extern int scripted_camera_step;  // value up to 7 gates the scripted button mask
extern char byte_2f490c;
extern char camera_byte_2f52ec;

// ---- Drone ----
extern int128 drone_block_240bc0;
extern int128 drone_block_240e40;
extern int128 block_2411c0;
extern int128 drone_block_241610;
extern float drone_data_243800[2];
extern float data_2438c0[2];
extern float data_243cb0[2];
extern uint8 drone_data_243dd8;
extern uint32 drone_data_244038[2];
extern uint8 drone_data_244868;
extern Vec256 drone_block_2450e0;
extern uint8 drone_data_27cf70;
extern float drone_data_27cfc0[4];
extern int drone_int_2cb4bc;
extern int drone_int_2cb4c0;
extern int int_2cb4c4;
extern int drone_mode_index;  // drone choice stepped up or down with the pad
extern int64 fpv_drone_data;  // loaded data block of the drone camera
extern int64 drone_physics_parameters;  // parameter block of the drone model
extern int64 drone_position_xy;  // x and y of the drone
extern int drone_position_z;  // height of the drone
extern int64 drone_velocity_xy;  // x and y speed of the drone
extern int drone_velocity_z;  // vertical speed of the drone
extern int drone_forward_vector;  // vector of the drone used in dot products
extern int drone_int_2d8044;
extern int drone_int_2d8048;
extern int64 drone_angle_values;  // attitude values of the drone
extern int128 drone_orientation;  // quaternion of the drone
extern Vec256 drone_motor_state;  // float values of the drone motors and sound
extern Vec256 drone_throttle_state;  // floats of motor thrust and battery
extern Vec256 drone_block_2d80a4;
extern int drone_peak_impact_value;  // largest value kept by the drone flight
extern int64 drone_status_block;  // seed and status bytes of the drone
extern int drone_home_position_z;  // height where the drone view started
extern Vec256 drone_stick_inputs;  // normalised stick values driving the drone
extern uint128 drone_data_2d8108;
extern int64 drone_previous_position;  // position copied from the last step
extern int drone_int_2d811c;
extern uint128 drone_data_2d8120;
extern uint8 data_2d8128;
extern int64 drone_long_2d812c;
extern int drone_int_2d8134;
extern int drone_int_2d8138;
extern int drone_int_2d813c;
extern int drone_heading_degrees;  // heading shown on the drone HUD
extern int drone_int_2d8144;
extern int64 drone_long_2d8148;
extern int64 long_2d815c;
extern int drone_hud_distance_value;  // float value shown on the drone HUD
extern int int_2d8640;
extern int64 long_2d8644;
extern int drone_int_2d864c;
extern int drone_int_2d8650;
extern int drone_int_2d8654;
extern int64 drone_button_latch;  // button bits latched during flight
extern int64 long_2d8660;
extern int drone_int_2d8668;
extern int drone_int_2d866c;
extern int drone_int_2d8670;
extern int drone_int_2d8674;
extern int64 drone_long_2d8678;
extern int drone_int_2d8680;
extern int drone_int_2d8684;
extern int128 drone_block_2d8688;
extern int drone_int_2d8698;
extern int drone_int_2d869c;
extern int drone_int_2d86a0;
extern int drone_int_2d86a4;
extern int64 drone_long_2d86a8;
extern int64 drone_long_2d86b0;
extern int drone_int_2d86b8;
extern int128 drone_block_2d86bc;
extern int64 drone_long_2d86cc;
extern int drone_int_2d86d4;
extern int drone_int_2d86d8;
extern int64 drone_long_2d86dc;
extern int drone_int_2d86e4;
extern int64 drone_long_2d86e8;
extern int drone_int_2d86f0;
extern int drone_int_2d86f4;
extern int drone_int_2d86f8;
extern int drone_int_2d86fc;
extern int drone_int_2d8700;
extern int drone_int_2d8704;
extern int drone_int_2d8708;
extern int drone_trick_count;  // number of tricks in the current combo
extern int drone_combo_state;  // state of the trick combo
extern int int_2d8834;
extern int int_2d8838;
extern int int_2d883c;
extern int drone_combo_score;  // score of the trick combo
extern int drone_flight_clock;  // seconds counted during the flight
extern int drone_combo_time_left;  // countdown in which the next trick counts
extern int drone_combo_message_time;  // countdown for showing the combo result
extern int int_2d8850;
extern int int_2d8854;
extern char drone_byte_2d8858;
extern char drone_byte_2d8859;
extern int drone_pending_buttons;  // button bits waiting for the drone update
extern char byte_2d8860;
extern int int_2d8864;
extern int drone_last_update_frame;  // frame of the last drone update
extern char byte_2d886c;
extern int drone_int_2d8878;
extern int drone_applied_mode;  // drone mode last applied
extern int int_2d8888;
extern int drone_boost_timer;  // float time accumulated up to 0.1 in drone flight
extern int drone_int_2f43b4;
extern int drone_int_2f43b8;
extern int drone_elapsed_time;  // float time accumulated during drone flight
extern int64 long_2f4920;

// ---- Emotes ----
extern uint8 loc_66850;
extern uint8 loc_66D50;
extern uint8 loc_67F50;
extern uint8 emotes_data_240914[4];
extern uint8 emotes_data_240de0;
extern double emotes_data_240ea0[2];
extern uint8 emotes_data_241020;
extern uint8 emotes_data_241130;
extern double emotes_data_241220[6];
extern double emotes_data_241360[2];
extern int16 emotes_data_2413a0[8];
extern int128 emotes_block_241bc0;
extern int128 emotes_block_242130;
extern int128 emotes_block_242300;
extern float emotes_data_2432b0[2];
extern uint32 emotes_data_243538[2];
extern float emotes_data_244580[2];
extern float emotes_data_244880[2];
extern uint32 emotes_data_244b20[8];
extern float emotes_data_244c00[8];
extern Vec256 emotes_block_244e60;
extern Vec256 emotes_block_245300;
extern char * aParty;
extern char * aLetGoToPlay;
extern char * aOnTheSpot;
extern char * aEmoteIcons;
extern char * aViEmotesLoaded;
extern char aViEmotes[10];
extern char * aEmoteWheelItsP;
extern char * aStop;
extern char * aEmoteWheelNoPi;
extern char * aYouCanWalk;
extern char * aWalk;
extern char * aPointWithTheRi;
extern char * aNote;
extern char * aPlaysOnce;
extern char * a12101a;
extern char * a101019;
extern char * aD5d0d6;
extern char * a73ffe2;
extern char * aEic1;
extern char * aEmotesFileMiss;
extern char * aImg78623711986;
extern int16 data_2c0c20[24];
extern float emotes_data_2c46c0[16];
extern uint8 emotes_data_2c4700;
extern uint8 emotes_data_2c470c;
extern uint8 emotes_data_2c4718;
extern uint32 emotes_data_2c4730[20];
extern uint8 emotes_data_2c4780;
extern uint8 emotes_data_2c4880;
extern int16 * emotes_data_2c48d4;
extern uint8 emotes_data_2c48e4;
extern uint8 emotes_data_2c4900[4];
extern uint8 emotes_data_2c4904;
extern uint8 * emotes_data_2c4910;
extern int16 emotes_data_2c4940[50];
extern int emote_wheel_stick_position;  // two stick bytes packed for the wheel
extern int emote_wheel_rotation;  // wheel value the wheel drawing negates
extern uint8 * emote_wheel_overlay;  // overlay picture objects of the emote wheel
extern uint8 emote_wheel_shape;  // child shape of the emote wheel
extern int has_emote_wheel_textures;  // whether wheel textures are loaded
extern uint8 emote_wheel_clip;  // flash object of the wheel that gets scaled
extern int64 emotes_long_2cbd58;
extern char is_emote_wheel_text_ready;  // state byte of the wheel drawing
extern int64 loaded_emotes_data;  // emote data read from the file
extern int int_2d0dd8;
extern int64 emote_frame_memory;  // memory area of the loaded emote data
extern int64 long_2d1448;
extern int64 emote_table;  // table of loaded emotes, 128 bytes each
extern int emotes_int_2d1994;
extern int128 block_2d3a9c;
extern int64 long_2d3aac;
extern int64 emote_target_list;  // list of peds targeted by emotes
extern int int_2d3ff0;
extern int is_emote_file_loaded;  // set when an emote command may run
extern int is_emote_group_mode_on;  // emote switch toggled by a menu command
extern int int_2d42b0;
extern int selected_time_effect_entry;  // one based entry chosen, 0 for none
extern int emote_load_error_state;  // state of loading the emotes file
extern int emotes_int_2f64a8;
extern int64 emote_wheel_textures[];  // array of emote wheel texture pointers
extern int emote_wheel_picture_set;  // set number used in wheel picture ids
extern int emotes_int_2feaa4;
extern int emotes_int_2feaa8;
extern int64 emote_wheel_shown_key;  // value compared to detect a wheel change
extern int is_emote_wheel_drawn;  // set on draw, cleared on texture release
extern int128 emotes_block_2feab8;
extern int64 emotes_long_2feac8;
extern int128 emotes_block_2fead0;
extern int emote_wheel_loaded_count;  // count of wheel textures loaded
extern int is_emote_overlay_shown;  // set on draw, cleared when hidden
extern int emote_wheel_font_size;  // size passed to the centered wheel text
extern int emote_wheel_elapsed_time;  // accumulated value reset at 91 in emote wheel
extern int emotes_int_2feaf0;
extern uint8 emotes_data_2feaf4;
extern int emotes_int_2ff3a4;
extern Vec256 emote_wheel_state_values;  // 32-byte animation state cleared on hide
extern int emote_wheel_blend_amount;  // value approached over time for wheel animation
extern int emote_wheel_fade_amount;  // value approaching one as the wheel appears
extern int64 emote_wheel_smoothed_vector;  // smoothed two float vector of the wheel
extern int emote_wheel_smoothed_angle;  // value eased with exponential decay
extern Vec256 emotes_block_2ff3e0;
extern int emotes_int_2ff404;
extern int emotes_int_2ff408;
extern int emotes_int_2ff40c;
extern int emotes_int_2ff410;
extern int emotes_int_2ff414;
extern int64 emote_wheel_last_movie;  // value compared with the current movie
extern int64 emotes_long_2ff420;
extern char emote_wheel_input_flag;  // byte set by pad hook and read by wheel
extern int emote_wheel_selected_index;  // selected entry number of the emote wheel
extern int int_30c190;
extern int64 emote_wheel_owner_key;  // value compared to tell if the wheel is valid
extern int64 menu_html_text_buffer;  // pointer to scratch buffer for label text
extern int64 emote_wheel_movie[];  // movie the wheel layers were created on
extern uint8 emote_wheel_root_layer;  // flash value of the wheel container
extern uint8 emote_wheel_ring_layer;  // flash layer drawn with line style
extern uint8 emotes_data_30ff80;
extern uint8 emote_wheel_segment_layer;  // flash layer for wheel segments
extern uint8 emotes_data_30ffe0;
extern uint8 emote_wheel_second_segment_layer;  // second cleared layer of the wheel
extern uint8 emotes_data_3103d0;
extern uint8 emote_wheel_picture_loader;  // picture loader added to the wheel
extern int emotes_int_310418;
extern uint8 emotes_data_310430;
extern uint8 emotes_data_310460;
extern int emotes_int_310490;
extern int emotes_int_310498;
extern int emotes_int_31049c;
extern int emotes_int_3104a0;
extern uint8 emotes_data_3104b0;
extern uint8 emotes_data_3104e0;
extern uint8 emotes_data_310510;
extern uint8 emotes_data_310540;
extern uint8 emotes_data_310570;
extern uint8 emotes_data_3105a0;
extern uint8 emotes_data_3105d0;
extern uint8 emotes_data_310600;
extern uint8 emotes_data_310780;
extern uint8 emotes_data_310c00;
extern uint8 emotes_data_310c30;
extern uint8 emotes_data_310c60;
extern uint8 emotes_data_3113b0;
extern uint8 emotes_data_311410;
extern uint8 emotes_data_311440;
extern uint8 emotes_data_311470;
extern uint8 emotes_data_3114a0;
extern uint8 emotes_data_3114d0;
extern uint8 emotes_data_311500;
extern uint8 emotes_data_311530;
extern uint8 emotes_data_311560;
extern uint8 emotes_data_311590;
extern uint8 emotes_data_311620;
extern uint8 emote_wheel_text_field_cache;  // cached text field records of the wheel
extern uint8 * emotes_data_311f20;
extern int emotes_int_311f38;
extern int emotes_int_311f3c;

// ---- Esp ----
extern uint8 loc_3183C;
extern uint8 loc_31843;
extern uint8 loc_32130;
extern uint32 esp_data_240d10[4];
extern uint32 esp_data_2414a0[4];
extern int128 block_241dd0;
extern uint32 esp_data_242530[4];
extern uint8 esp_data_2426f0;
extern uint8 esp_data_2428c8;
extern float data_242ac8[2];
extern uint8 esp_data_243360[8];
extern float esp_data_2435f8[2];
extern uint8 esp_data_244268;
extern uint32 esp_data_244a00[8];
extern char * aFoot;
extern char * aPelvis;
extern char * aUpperarm;
extern char aBackNeck_0[12];
extern char * aThigh;
extern char * aCalf;
extern char * aSpine;
extern char * aClavicle;
extern char * aHead;
extern char * aRoot_0;
extern uint32 esp_data_27cd80[8];
extern int128 esp_block_27cda0;
extern uint8 esp_data_27cdc0;
extern int esp_int_2cb3f4;
extern int esp_int_2cb3fc;
extern int esp_int_2cb404;
extern int int_2cb408;
extern int esp_target_write_index;  // buffer index of ESP targets being written
extern int esp_distance_limit;  // ESP setting used as a float distance value
extern int esp_int_2cb418;
extern int esp_color_choice;  // chosen ESP color option
extern int esp_int_2cec84;
extern int esp_int_2cec88;
extern int esp_int_2cecf0;
extern int int_2cecf4;
extern int esp_int_2ced00;
extern int is_draw_overridden;  // state that changes how glyphs are drawn
extern int projected_point_depth;  // depth of the last projected point
extern int64 esp_record_list;  // pointer to ESP records by entity
extern int int_2f3a84;
extern int esp_int_2f3a8c;
extern int esp_collect_phase;  // counter cycling 0 to 3 across collects
extern int64 esp_shared_data;  // pointer to ESP target data block
extern int64 long_2f3aa0;
extern int esp_int_2f3aa8;
extern int esp_int_2f3aac;
extern int esp_outline_color_index;  // outline colour index picked for the ESP
extern int esp_int_2f3ab4;
extern int esp_int_2f3ab8;
extern int esp_int_2f3abc;
extern int64 outline_effect_settings;  // pointer to the game outline settings record
extern int64 outline_effect_color_block;  // pointer holding the outline colour value
extern int outline_color_applied;  // colour value last written to the outline
extern int outline_width_applied;  // float value written to the outline settings
extern int esp_int_2f3ad8;
extern int esp_int_2f3adc;

// ---- Faces ----
extern char * pointer_2253a0[2];
extern Vec256 faces_block_244960;
extern Vec256 block_244f80;
extern char * aAnimationsSetP_0;
extern char * aFaceUnkitCaptu;
extern char * aFaceClipStopsT;
extern uint8 faces_data_26c480;
extern uint8 data_27a040[128];
extern uint32 data_27a0f0[8];
extern uint32 data_27d380[20];
extern uint32 data_27d3d0[15];
extern uint8 faces_data_27d40c[20];
extern uint32 faces_data_27d420[8];
extern uint32 faces_data_27d440[116];
extern uint32 faces_data_27d610[12];
extern int particle_effect_scale_tenths;  // effect size setting in tenths
extern int faces_int_2cb5e4;
extern int faces_int_2cb5e8;
extern int faces_int_2de9a8;
extern int is_invisibility_enabled;  // combined player switch blocking rewind, set by menu
extern int particle_effect_choice;  // index into table of particle effects
extern int int_2f4c74;
extern int faces_int_2f4c7c;
extern int effect_color_choice;  // colour option of the effects
extern int face_preset_group;  // index into table of face preset ranges
extern int faces_int_2f4c88;
extern int face_preset_choice;  // chosen preset, valid from 1 to 58

// ---- Files ----
extern char * aOutOfMemory_0;
extern char * aNoCarsSavedYet;
extern char * aFavoritesAreNo;
extern char * aTmp;
extern char * aFavoritesAreBu;
extern char * aDataLeonidaCon_0;
extern char aDataLeonidaCon_1[32];
extern char * aNeedsLoaderUpd;
extern char * aDamagedFileNot;
extern char * aDataLeonida;
extern char * aDataFileDiffer;
extern char * aDataNotAvailab;
extern char * aDataReadErrorS;
extern uint8 data_268180[192];
extern int data_table_last_status;  // last value noted while reading a data table record
extern int64 (*file_open_function)(uint64, uint64, uint64);  // pointer to the system file open function
extern int64 (*file_read_function)(uint64, uint64, uint64);  // pointer to the system file read function
extern uint8 file_write_function;  // pointer to a system file function used for writing
extern int64 (*data_2cec40)(uint64, uint64, uint64);
extern int64 game_data_table_base;  // base of the game data tables
extern int64 outfit_pack_data;  // outfit pack memory used for textures
extern uint8 outfit_pack_block_states[128];  // load state byte of each pack block
extern int has_data_file_been_requested;  // set when a data file entry was asked for
extern int are_favorites_loaded;  // whether the saved favorites are available
extern uint64 files_data_2deba0[256];
extern int64 data_table_memory;  // memory of the loaded data tables
extern int data_load_status;  // status of the data loading, negative on failure
extern int data_load_failure_count;  // failed attempts, gives up at 3
extern int has_data_argument_error;  // set when the data read returned code -22
extern int data_request_count;  // count of data record requests
extern int64 data_request_buffer;  // buffer shared with the data loader
extern int32 cached_record_keys[23];  // keys of the cached data records
extern uint8 files_data_2df42f;
extern uint8 cached_record_states[24];  // state byte of each cached record
extern int last_data_request_frame;  // frame of the last data record request
extern uint32 cached_record_sizes[20];  // size of each cached record
extern uint32 cached_record_last_used[24];  // frame each cached record was last used
extern int data_cache_next_slot;  // cache slot used next
extern uint32 data_request_slot_queue[16];  // cache slots queued for loading
extern int int_2ed75c;
extern Vec256 block_2ed760;

// ---- First Person ----
extern int128 first_person_block_240d80;
extern int128 first_person_block_240ef0;
extern int128 first_person_block_240f90;
extern int128 block_2410b0;
extern int128 first_person_block_2418e0;
extern int128 first_person_block_241c50;
extern int128 block_241de0;
extern float first_person_data_2428d8[2];
extern float first_person_data_242a18[2];
extern float first_person_data_243010[2];
extern float first_person_data_2434f0[2];
extern uint8 first_person_data_243688[8];
extern float first_person_data_243950[2];
extern uint32 first_person_data_243a58[2];
extern float first_person_data_243bb8[2];
extern uint8 first_person_data_243ca8;
extern float first_person_data_244030[2];
extern float first_person_data_244650[2];
extern uint32 first_person_data_244788[2];
extern char * aFpv;
extern char * aNoFlatGroundIn;
extern char * aFpvSAtDDD;
extern char * aTheGameRefused_9;
extern char * aFpvFpvBinIsNot;
extern int16 first_person_data_27ce10[82];
extern uint8 first_person_data_27ceb5;
extern uint8 first_person_data_27cece;
extern uint8 first_person_data_27cee0;
extern uint8 first_person_data_27cf10;
extern uint8 first_person_data_27da40;
extern uint8 first_person_data_27db00;
extern uint8 first_person_data_27df58[6];
extern uint8 first_person_data_27df5e[18];
extern uint16 data_27df70[520];
extern uint8 first_person_data_27e380;
extern uint8 first_person_data_27e3e3;
extern int selection_box_kind;  // style number of the box being drawn or probed
extern uint32 camera_probe_distances[4];  // float probe results around the camera
extern int speed_effect_blend;  // float 0 to 1 blend of the speed camera effect
extern int first_person_int_2cb49c;
extern int floor_height_ahead;  // floor height found ahead of the camera
extern int first_person_int_2cb4a4;
extern int first_person_int_2cb4a8;
extern int obstacle_clearance_factor;  // float 0 to 1 clearance seen by the camera probe
extern int camera_view_field_of_view;  // number setting passed to the camera view
extern int first_person_int_2cb610;
extern int first_person_int_2cb614;
extern int first_person_int_2cec9c;
extern int camera_working_data;  // camera object and data of the view
extern int applied_camera_field_of_view;  // field of view last applied to the view
extern int first_person_int_2d7f74;
extern int camera_view_heading;  // heading taken when the view starts
extern int camera_view_bone_index;  // index used by first person view, -1 for none
extern int camera_view_yaw;  // yaw angle of the camera view
extern Vec256 camera_view_smoothing_state;  // float state reset when the view starts
extern int first_person_int_2d7fa4;
extern uint8 data_2d7fa8;
extern int first_person_int_2d7fac;
extern int int_2d7fb0;
extern int first_person_int_2d7fb4;
extern int first_person_int_2d7fb8;
extern int128 camera_subject_handle;  // handle of the entity the camera follows
extern int is_camera_holding_subject;  // whether the camera holds the subject entity
extern int camera_subject_saved_physics;  // value used to restore the subject physics
extern int first_person_int_2d7fdc;
extern int free_camera_position_z;  // height of the free camera
extern int64 orbit_guide_target_point;  // point the camera guide line is drawn to
extern int first_person_int_2d8000;
extern int64 first_person_long_2d8004;
extern int first_person_int_2d800c;
extern char first_person_byte_2eba78;
extern int camera_first_view_state;  // camera state cleared when a view starts
extern int camera_second_view_state;  // second camera state cleared with a view
extern int camera_third_view_state;  // third camera state cleared with a view
extern int is_spooner_camera_active;  // set by the spooner and cleared by other views
extern int camera_preset_index;  // chosen camera preset, below 5 and 7 special
extern int64 camera_target_vehicle[];  // entity value found when probing surroundings
extern int64 camera_pool_object_one;  // pool object found by hash, flags tested
extern int64 camera_pool_object_two;  // second pool object found by hash
extern int camera_subject_height;  // measured value used to set camera height
extern int camera_subject_length;  // measured value used to set camera distance
extern int first_person_int_2f3fc0;
extern int128 camera_probe_info;  // block of probed values and flags of the subject
extern int int_2f4028;
extern int first_person_int_2f4054;
extern int first_person_int_2f4058;
extern char is_camera_pool_flag_wanted;  // flag from probe gating pool object test
extern char first_person_byte_2f405d;
extern int16 camera_short_2f405e;
extern char byte_2f4061;
extern char byte_2f4062;
extern char byte_2f4063;
extern char first_person_byte_2f4064;
extern int128 follow_camera_pose;  // block of follow camera pose values
extern int64 follow_camera_state;  // cleared block of smoothed camera motion values
extern int first_person_int_2f4080;
extern int follow_camera_yaw_offset;  // angle offset used in orientation and shake
extern int first_person_int_2f4088;
extern int first_person_int_2f408c;
extern int first_person_int_2f4090;
extern int follow_camera_speed_blend;  // smoothed factor driving shake and orientation
extern int first_person_int_2f4098;
extern int first_person_int_2f409c;
extern int first_person_int_2f40a0;
extern int first_person_int_2f40a4;
extern int first_person_int_2f40a8;
extern int vehicle_camera_side_speed;  // smoothed velocity component of the vehicle
extern int vehicle_camera_forward_speed;  // second smoothed velocity component
extern int first_person_int_2f40b4;
extern int first_person_int_2f40b8;
extern int follow_camera_flat_speed;  // speed magnitude used by camera motion
extern int128 follow_camera_slip_values;  // values of velocity cross terms for camera
extern int first_person_int_2f40d0;
extern int camera_shake_impact_amount;  // smoothed impact value that adds to shake
extern int first_person_int_2f40d8;
extern int128 vehicle_camera_motion_offsets;  // smoothed motion offsets applied to orientation
extern int first_person_int_2f40ec;
extern int64 first_person_long_2f40f0;
extern int64 first_person_long_2f40f8;
extern int follow_camera_last_height;  // value compared to measure height change
extern int first_person_int_2f4104;
extern int first_person_int_2f4108;
extern int first_person_int_2f410c;
extern int first_person_int_2f4110;
extern int first_person_int_2f4114;
extern int first_person_int_2f4118;
extern int first_person_int_2f411c;
extern int first_person_int_2f4120;
extern int64 first_person_long_2f4124;
extern int first_person_int_2f412c;
extern int first_person_int_2f4130;
extern int first_person_int_2f4134;
extern int64 first_person_long_2f4138;
extern int first_person_int_2f4140;
extern int first_person_int_2f4144;
extern int first_person_int_2f4148;
extern int first_person_int_2f414c;
extern int first_person_int_2f4150;
extern int64 first_person_long_2f4154;
extern float first_person_int_2f415c[4];
extern int first_person_int_2f416c;
extern int first_person_int_2f4170;
extern int first_person_int_2f4174;
extern int speed_effect_amount;  // float level of speed camera effects
extern int64 speed_effect_velocity;  // velocity vector copied for speed effects
extern int first_person_int_2f4184;
extern int64 first_person_long_2f4188;
extern int first_person_int_2f4190;
extern int first_person_int_2f4194;
extern int first_person_int_2f4198;
extern int first_person_int_2f419c;
extern int first_person_int_2f41a0;  // smoothed blend factor for speed effects
extern int64 first_person_long_2f41a4;
extern int first_person_int_2f41ac;
extern int first_person_int_2f41b0;
extern int first_person_int_2f41b4;
extern int first_person_int_2f41c0;
extern char is_follow_camera_active;  // set while the follow camera runs
extern char first_person_byte_2f41c5;
extern char first_person_byte_2f41c6;
extern int16 first_person_byte_2f41c7;
extern int camera_frame_delta_time;  // time step used by camera smoothing
extern int int_2f4498;
extern int camera_subject_base_z;  // value read from the subject, used as height base
extern int first_person_int_2f44a0;
extern int first_person_int_2f44a4;
extern uint8 camera_probe_angles;  // array of angles offset by frame time
extern int first_person_row_count;  // number of rows of the first person page
extern int first_person_row_offset;  // start of the page rows in the word table

// ---- Fitness ----
extern char * fitness_pointer_224a90[3];
extern uint8 data_2406f4[4];
extern uint8 fitness_data_2408b4[4];
extern uint32 fitness_data_240c20[4];
extern uint32 fitness_data_241e80[4];
extern uint32 data_2443b8[2];
extern uint8 data_244908;
extern char * aFitnessCharDRo;
extern uint8 data_265827;
extern char aPzdPdd[11];
extern int64 stat_record_table[];  // table of pointers to fitness stat records
extern int64 stat_history_base;  // start address of the stat history memory
extern int64 stat_history_size;  // byte length of the stat history memory

// ---- Flash Ui ----
extern uint8 * flash_ui_pointer_23f6d0;
extern char * flash_ui_pointer_23f720[9];
extern char * flash_ui_pointer_23f760;
extern int128 flash_ui_block_240cd0;
extern int128 block_241010;
extern int128 flash_ui_block_241350;
extern uint32 flash_ui_data_241d90[4];
extern Vec256 block_2450c0;
extern Vec256 block_245140;
extern Vec256 flash_ui_block_2453a0;
extern char * aColorThemeAcce;
extern char aBlipEmojiFireB[50];
extern char * aArray;
extern char * aHotkeyGlyphsIn;
extern char * aHtmltext;
extern char * aFontFontFaceFo;
extern char * aPAlignCenterFo_0;
extern char aMovementHeight[18];
extern char * aDrawrect;
extern char * aDrawroundrect;
extern char * aGetchildat;
extern char * aFilters;
extern char * aLnhkglyphs;
extern char aMinimapGraphic[17];
extern char aCloudColor[12];
extern char * aBackgroundcolo;
extern char * aBeginfill;
extern char * aEndfill;
extern char aUpperThighWidt[18];
extern char * aPush;
extern char * aFlashDisplaySp;
extern char * aDrawellipse;
extern char * aFlashDisplaySh;
extern char aBuildName[11];
extern char * aDrawcircle;
extern char * aBackground;
extern char * aAddchild;
extern char * aFlashTextTextf;
extern char * aHudFlagXDHeldD;
extern char * aPlatformPs5Inp;
extern char aSize46Color[20];
extern char * aSize26ColorD2d;
extern uint16 flash_ui_data_2c41e8[8];
extern uint8 flash_ui_data_2c41f8;
extern uint8 flash_ui_data_2c4214[5];
extern uint8 flash_ui_data_2c4219[7];
extern uint8 flash_ui_data_2c43d2[14];
extern uint16 flash_ui_data_2c4440[176];
extern uint8 flash_ui_data_2c5590;
extern uint8 flash_ui_data_2c5b80;
extern uint32 hud_flag_hold_values[4];  // values held per HUD flag
extern int is_color_tag_text_enabled;  // whether color tags are turned into html
extern uint8 * flash_ui_data_2ebe29;
extern uint8 * flash_ui_data_2ebe34;
extern uint8 * flash_ui_data_2ebe48;
extern uint8 * flash_ui_data_2ebe51;
extern uint8 * flash_ui_data_2ebe5b;
extern uint8 * flash_ui_data_2ebe5e;
extern uint64 flash_ui_data_2f4700;
extern uint32 held_hud_flags[4];  // array of HUD flags kept held
extern uint64 flash_ui_data_2f97f8;
extern int64 flash_counter_handle;  // handle where page counter text is set
extern int64 flash_row_handles[];  // handles of flash menu rows
extern int64 long_2fe530;
extern int flash_menu_movie_stamp;  // copy of a movie value to detect reload
extern int flash_counter_cycle;  // cycles 0 to 2 on update
extern int flash_row_cycle;  // second cycle 0 to 2 on update
extern int flash_ui_int_2fe564;
extern int flash_ui_int_2fe568;
extern int flash_shown_selected_row;  // row index last shown in flash menu
extern int flash_ui_int_2fe570;
extern int flash_ui_int_2fe574;
extern int flash_ui_int_30396c;
extern uint8 cloned_text_format_data;  // copied text format records
extern int flash_ui_int_30c165;
extern int16 flash_ui_short_30c171;
extern uint8 button_glyph_container;  // flash value icons are added to
extern uint8 flash_ui_data_30c1a8;
extern int flash_ui_int_30c1c0;
extern uint8 flash_ui_data_30c298;
extern uint8 flash_ui_data_30c478;
extern Vec256 flash_ui_block_30d158;
extern int64 draw_cache_owner;  // object the cached shapes belong to
extern char is_draw_cache_enabled;  // lets flash property and method calls be cached
extern char is_draw_cache_frame_open;  // set for a cache frame, checked on flush
extern int64 long_30d588;
extern int draw_cache_used_count;  // cached calls counted during a frame
extern int draw_cache_entry_count;  // number of cached draw entries
extern int64 draw_cache_hash_table;  // pointer to 16-byte hashed cache slots
extern uint8 draw_cache_entries[31];  // 32-byte records of cached shapes
extern uint8 flash_ui_data_30d5bf;
extern int draw_cache_current_index;  // entry index of the current draw call
extern int64 draw_cache_call_list;  // pointer to recorded draw call keys
extern uint8 tracked_widget_rects;  // rectangles of game menu widgets with stamps
extern int flash_ui_int_30f174;
extern int tracked_rect_max_age;  // frames a tracked rectangle stays fresh
extern uint8 game_menu_root_child;  // flash value of a found menu child
extern uint8 game_menu_item_child;  // flash value of a nested child
extern uint8 game_menu_leaf_child;  // flash value of the first leaf child
extern uint8 * flash_ui_data_30fee0;
extern uint8 flash_ui_data_31cb60;

// ---- Game Objects ----
extern float game_objects_data_244780[2];
extern char * aModelPedXHasNo;
extern char * aScaleHookDOnXV;
extern uint8 game_objects_data_265c10;
extern uint8 game_objects_data_279830;
extern uint8 data_284180[96];
extern int64 spooner_aim_position;  // position under the spooner aim, used by ground probe
extern char byte_2ce8bd;
extern Vec256 block_2ce910;
extern int64 game_objects_long_2d1160;
extern int game_objects_int_2d1168;
extern char game_objects_byte_2d1170;
extern int int_2d1998;
extern int64 entity_scale_hook_data;  // data of the entity scale hook slots
extern uint8 game_objects_data_2da990;
extern uint8 entity_scale_vtable;  // replacement function table used to scale entities
extern int64 game_objects_long_2dab18;
extern Vec256 * script_event_arguments;  // argument block of the game script event
extern int64 game_objects_long_2e2910;
extern int64 game_objects_long_2e2918;
extern int64 game_objects_long_2e2920;
extern uint8 game_objects_data_2e2960;
extern uint8 game_objects_data_2e2a00;
extern int script_event_result;  // result value of the game script event
extern int64 patched_script_thread;  // script thread state patched for the event
extern int game_objects_int_2e2ab0;
extern Vec256 * ped_event_arguments;  // argument block of the event run as ped
extern int64 game_objects_long_2e2fe0;
extern int64 game_objects_long_2e2fe8;
extern int64 game_objects_long_2e2ff0;
extern uint8 game_objects_data_2e3030;
extern uint8 game_objects_data_2e30d0;
extern int ped_event_result;  // result value of the event run as ped
extern int64 event_thread_state;  // thread state patched for the ped event
extern int game_objects_int_2e3180;
extern Vec256 game_objects_block_2eb3c0;
extern Vec256 game_objects_block_2eb3e0;
extern Vec256 game_objects_block_2eb400;
extern Vec256 game_objects_block_2eb420;
extern Vec256 game_objects_block_2eb440;
extern Vec256 game_objects_block_2eb460;
extern int128 game_objects_block_2eb480;
extern int game_objects_int_2eb490;
extern int is_ground_probe_wanted;  // byte asking the ground probe to run
extern int64 drawable_bounds_cache;  // pointer to cached model bounds entries
extern int game_objects_int_2f4798;
extern int64 long_2f47a0;
extern uint128 * forced_values_copy;  // saved copy of 0x22F8 bytes of game data
extern uint8 game_objects_data_2f7668;

// ---- Helper Requests ----
extern uint8 helper_requests_data_230910;
extern uint8 helper_requests_data_2309d0;
extern int128 block_241f20;
extern char * aWaitingForTheH;
extern int int_2e3acc;

// ---- Hud ----
extern uint64 data_222490[10];
extern uint8 data_2227e0;
extern double hud_data_240dc0[2];
extern double hud_data_240e90[2];
extern double hud_data_240ff0[2];
extern int128 block_241200;
extern float hud_data_241280[4];
extern uint8 hud_data_241470;
extern uint8 hud_data_241750;
extern uint8 hud_data_241870;
extern int128 hud_block_241890;
extern double hud_data_241940[2];
extern int128 block_241c80;
extern uint8 hud_data_241cb0;
extern int128 block_241f80;
extern uint8 hud_data_242190;
extern int128 hud_block_242500;
extern int128 block_242660;
extern uint32 hud_data_243af8[2];
extern Vec256 block_244c60;
extern Vec256 block_244d40;
extern Vec256 block_245000;
extern Vec256 block_245180;
extern char a0123456789abcd[23];
extern char * aNeonGlow;
extern char * aNeonDigits;
extern char aSInARowAtMS[22];
extern char * aLnhunger;
extern char * aSpeedo;
extern char * aMoveto;
extern char * aLineto;
extern char aResetTheRotati[19];
extern char * aNeon_0;
extern char * aNeonSheen;
extern char a120KmH[9];
extern char * aGetchildbyname;
extern char * aSpeedoGaugeMad;
extern char * aScaley;
extern char * aEasy;
extern char * aBody;
extern char * aScalex;
extern char aRedLineV[11];
extern char * aGear;
extern char * aAcro;
extern char * aAngl;
extern char * aFuel;
extern char * aMi;
extern char * aMph;
extern char * aKmH_0;
extern char * aEngine;
extern char * aDisarmed;
extern char * aSize96ColorFff;
extern char * aImg52350170813;
extern char * aRpmX100;
extern char * aRpmX1000;
extern char aAirSuspPartXAx[41];
extern char a50[5];
extern char * aSize36ColorBbb;
extern char hud_data_26581e[9];
extern float hud_data_2c5320[12];
extern uint8 hud_data_2c5350;
extern uint8 hud_data_2c5360;
extern char hud_data_2c5374[12];
extern uint8 hud_data_2c5380;
extern uint8 hud_data_2c53e0[45];
extern int hud_data_2c5448[3];
extern char hud_data_2c54c0[20];
extern int int_2c902c;
extern int portal_render_hook_slot;  // slot of the portal render hook, -1 when removed
extern int is_drone_hud_alternate;  // drone switch toggled by a pad press
extern int speedometer_shown_gear;  // last value drawn on the speedometer, -2 to redraw
extern int speedometer_shown_speed;  // last speed drawn on the speedometer, -1 to redraw
extern uint8 * hud_pointer_2cc428;
extern uint8 hud_data_2cc438;
extern uint8 * hud_pointer_2cc5b8;
extern uint8 speedometer_dial_clip;  // flash clip holding the gauge picture
extern char hud_byte_2cc73c;
extern int status_bar_fill_width;  // number used to size the status bar row
extern int hud_int_2cc8f4;
extern int int_2cc8f8;
extern int hud_int_2cc8fc;
extern int hud_int_2cc900;
extern int hud_int_2cc904;
extern int hud_int_2cc90c;
extern uint32 hud_data_2cc910[4];
extern int hud_int_2cc920;
extern int hud_int_2cc928;
extern int int_2cd648;
extern int64 long_2cd7c0;
extern int64 long_2cd938;
extern uint8 data_2d3ba0;
extern int64 drone_home_position_xy;  // x and y where the drone view started
extern int int_2f47e0;
extern int render_shutdown_wait_frames;  // frames waited up to 60 during shutdown
extern int64 render_hook_slot;  // pointer restored when the render hook is removed
extern int64 long_2f61c8;
extern uint8 data_2f61f0;
extern int speedometer_color_choice;  // theme colour option, up to 6 and 7 special
extern int speedometer_position_choice;  // preset position, 1 to 4
extern int speedometer_position_nudge;  // offset option from -10 to 10
extern uint8 hud_text_item_values;  // 48-byte flash values of HUD text items
extern uint8 data_316e10;
extern uint8 hud_picture_item_values;  // second range of 48-byte HUD item values
extern uint8 hud_picture_value_base;  // end of picture range, base for HUD pictures
extern uint8 data_317590;
extern float hud_item_visibility_cache[207];  // cached visible state per HUD item
extern char is_speedometer_shown;  // byte set while speedometer is drawn
extern int speedometer_retry_at;  // clock value 30 ticks ahead for speedometer
extern int64 hud_long_318428;
extern int64 speedometer_smoothed_speed;  // smoothed value shown by the speedometer
extern int64 speedometer_last_time_us;  // microsecond time of the last draw
extern int64 hud_long_318440;
extern int64 hud_long_318448;
extern int64 speedometer_shown_since;  // time used for speedometer animation
extern int64 speedometer_movie;  // movie the speedometer shapes belong to
extern uint8 hud_data_318460;
extern uint8 speedometer_dial_shape;  // flash shape of the dial face
extern uint8 hud_data_3184c0;
extern uint8 hud_data_3184f0;
extern uint8 hud_data_318520;
extern uint8 hud_data_318550;
extern uint8 hud_data_318580;
extern uint8 hud_data_3185b0;
extern uint8 speedometer_fill_shape;  // flash shape filled on speedometer
extern uint8 hud_data_318670;
extern uint8 speedometer_gauge_shape;  // flash shape of the gauge bar
extern int128 hud_block_318700;
extern int64 hud_long_318710;
extern int64 hud_long_318718;
extern int speedometer_redraw_frame;  // clock value of the last speedometer redraw
extern int speedometer_redraw_style;  // style value of the last redraw
extern int hud_int_318728;
extern Vec256 speedometer_shown_values;  // copy of vehicle values used to draw
extern int64 speedometer_shown_extra_values;  // copy of the two extra vehicle values
extern int64 hud_long_318758;
extern int64 speedometer_digit_drum_state[];  // positions and values of the digit drums
extern int64 speedometer_needle_smoothing;  // smoothed needle value, time constant 0.04
extern int64 speedometer_bar_smoothing;  // smoothed bar value, time constant 0.05
extern int64 hud_long_318778;
extern uint8 hud_data_318780;
extern int128 hud_block_318838;
extern int hud_int_318848;
extern int hud_int_31884c;
extern int hud_int_318850;
extern int64 hud_long_318854;
extern int hud_int_31885c;
extern int hud_int_318888;
extern uint8 * hud_data_31888c;
extern int128 hud_long_3188a0;
extern int64 hud_long_3188b0;
extern uint8 speedometer_shapes;  // flash values of speedometer gauge shapes
extern uint8 hud_data_3188f0;
extern uint8 speedometer_plate_shape;  // flash shape of the beveled plate
extern uint8 hud_data_318980;
extern uint8 speedometer_glow_shape;  // flash shape of a glow rectangle
extern uint8 hud_data_3189e0;
extern uint8 hud_data_318a10;
extern uint8 hud_data_318a40;
extern uint8 hud_data_318a70;
extern uint8 hud_data_318aa0;
extern uint8 hud_data_318ad0;
extern uint8 hud_data_318b30;
extern uint8 hud_data_318b60;
extern uint8 hud_data_318b90;
extern uint8 hud_data_318e30;
extern uint8 hud_data_318e60;
extern uint8 hud_data_318f20;
extern uint8 speedometer_color_transform;  // flash color transform object
extern int64 status_bar_row_values[];  // data used to draw status bar rows
extern uint8 hunger_sprite_value;  // flash value of the hunger sprite
extern int hud_int_319ca0;
extern uint8 status_bar_shape;  // flash shape status bar rectangles are drawn on
extern uint8 data_319e98;
extern uint8 data_319ec8;
extern Vec256 menu_draw_block_31a218;
extern int64 long_31a260[];
extern uint8 data_31a398;
extern uint8 data_31a630;
extern uint8 hud_text_last_values;  // last shown value per HUD text element
extern int hud_attitude_value;  // value set by attitude tape drawing
extern int int_31b710;
extern int int_31b714;
extern uint8 data_31b7c0;
extern uint8 hud_vector_shape;  // flash shape for HUD glyphs and outlines
extern uint8 hud_polygon_shape;  // flash shape for HUD polygons

// ---- Input ----
extern float input_data_242cd0[2];
extern uint8 data_243e98[8];
extern char aTwoWheelsR[13];
extern char aTwoWheelsL[13];
extern uint8 input_data_27b048;
extern uint16 data_27d726[13];
extern uint16 data_2c4030[16];
extern int remote_pose_part_mask;  // bits saying which remote player pose parts are used
extern int is_online_look_sync_enabled;  // switch for using remote player look and USB input
extern int input_int_2ca8cc;
extern int input_int_2ca8d0;
extern int input_int_2ca8d4;
extern int int_2cb3b8;
extern int is_menu_shutting_down;  // set in main tick, stops game hooks from acting
extern int input_event_counters[];  // counters and measures of input and remote poses
extern int taken_button_mask;  // bits of button presses already taken
extern Vec256 input_block_2e2f10;
extern int64 motion_device_state;  // state of the hooked input device
extern int remote_input_mode;  // mode of remote player input sampling
extern int spooner_pad_button_bits;  // pad bits saved per tick for spooner mode
extern int64 phone_browser_shared_data;  // pointer to browser shared block
extern int int_2f3834;
extern char byte_2f46e0;
extern int menu_input_block_value;  // nonzero blocks menu input
extern int int_2f4724;
extern uint32 hotkey_slot_values[5];  // values stored per hotkey slot
extern int input_int_2f68b4;
extern int int_2ff728;
extern int input_int_301e40;
extern int64 input_long_301e50;
extern int menu_repeat_phase_remaining;  // remaining ticks of the repeat phase
extern int blocked_input_text;  // text copied while menu blocks game input
extern int input_int_3038d4;
extern int input_int_30ba50;

// ---- Integrity ----
extern Vec256 integrity_block_244da0;
extern char * aStUX;
extern uint8 integrity_data_266440;
extern char a3gpzI[7];
extern uint32 * sealed_image_range;  // offset and length of the image range that is hashed and checked
extern uint32 data_2c90f4;
extern int integrity_seal_magic;  // start of the seal header, compared to a magic value
extern int integrity_seal_version;  // version word of the seal header
extern int integrity_check_count;  // count of sealed entries, up to 8
extern uint8 integrity_data_2cd308;
extern int64 integrity_long_2cd488;
extern int protected_block_state;  // result of decrypting the protected block
extern int integrity_int_2d3b88;
extern uint8 protected_string_block[41];  // decrypted protected strings
extern int int_2f1784;
extern int int_2f1788;

// ---- Inventory ----
extern uint64 inventory_data_222640[4];
extern char * aWeapSetLocXXAt;
extern uint8 inventory_data_272fd0;
extern uint8 inventory_data_272ff0;
extern uint8 inventory_data_279ad0;
extern Vec256 inventory_data_2ea960;
extern int64 inventory_long_2ea988;
extern int inventory_int_2ea9c4;
extern int inventory_int_2ea9d0;
extern int inventory_int_2ea9d4;
extern int inventory_int_2ea9d8;
extern Vec256 * inventory_data_2ea9f0;
extern int inventory_query_result;  // result value of the inventory call
extern uint32 * inventory_data_2eb560;
extern int64 item_move_first_struct;  // call structure used to move an item
extern int inventory_int_2eb578;
extern uint32 * inventory_data_2eb584;
extern int64 inventory_long_2eb598;
extern int64 item_move_second_struct;  // second call structure used to move an item
extern int inventory_int_2eb5a8;
extern int inventory_int_2eb5ac;
extern int inventory_int_2eb5b0;
extern int inventory_int_2eb5b4;
extern int inventory_int_2eb5bc;
extern char inventory_byte_2eb5c4;
extern char inventory_byte_2eb5c5;
extern char inventory_byte_2eb5c6;
extern uint8 weapon_item_info;  // item info structure filled by the game
extern int64 long_2eb5d0;
extern int int_2eb5d8;
extern int64 long_2eb5f0;

// ---- Language ----
extern uint8 language_data_2250a0;
extern char * language_pointer_23eba0[2];
extern char * aOutOfMemoryEng;
extern char * aReadErrorEngli;
extern char * aNoLoaderHelper;
extern char * aNoLanguageJson;
extern char * aHelperNotAnswe_0;
extern char * aLanguageJsonTo;
extern char * aOffEnglish;
extern char * aLoaderUpdateNe_0;
extern char * aLangLanguageJs;
extern char * aTextsLoaded;
extern char * aReading;
extern char * aLangDTextsDByt;
extern char * aLanguageJsonIs;
extern int menu_language_choice;  // chosen language of the menu text, 0 for none
extern int64 cached_entry_queue;  // queue of 64 requested text or asset entries
extern uint8 language_data_2e3a00;
extern int64 language_file_data;  // loaded translation file
extern int language_load_result;  // result of loading the language file
extern int loaded_language_choice;  // language the loaded file belongs to
extern int language_load_started_frame;  // frame the language load was started
extern uint8 language_status_text;  // status text of the language loading
extern int64 active_translation_table;  // translation data in use, 0 for none
extern int64 language_file_buffer;  // shared buffer the language file is read into
extern int language_int_30ba54;
extern int language_int_30ba58;
extern uint8 * language_data_30ba60;

// ---- Layout ----
extern uint8 layout_data_22909c;
extern double layout_data_241250[2];
extern uint8 layout_data_241450;
extern uint8 layout_data_241720;
extern uint8 layout_data_241730;
extern uint8 layout_data_241850;
extern int128 layout_block_2419c0;
extern double layout_data_241c10[2];
extern int128 layout_block_241f60;
extern int128 layout_block_2422f0;
extern int128 layout_block_2425b0;
extern char * aDataLeonidaCon_2;
extern char aLayoutCfgLoade[18];
extern char * aLayoutCfgNotUs;
extern int64 list_right_margin;  // layout value for the list right edge
extern int64 menu_panel_width;  // width of the menu panel in layout units
extern int64 layout_long_2cb6a8;
extern int64 menu_bottom_margin;  // space kept below the rows
extern int visible_rows_per_page;  // number of rows shown per page
extern int layout_int_2cb6e8;
extern int64 long_2cb6f0;
extern int64 menu_footer_height;  // height of the footer below the rows
extern int configured_rows_per_page;  // row count read from the layout config, up to 60
extern int layout_int_2cb9f8;
extern int64 menu_visible_height;  // animated double height of the option list
extern int layout_save_due_at;  // clock value when layout or theme is saved
extern int layout_int_3038d8;
extern int layout_int_3038dc;
extern int layout_int_3038e0;
extern int64 layout_long_3038e8;
extern float row_style_offsets[23];  // per row style offset table

// ---- Log ----
extern char * aRwheelListSXXX;
extern char * aGuardSXX;
extern char * aDataLeonidaLog;
extern char * aDataLeonidaLog_0;
extern char aPsa_0[4];
extern char * aDataLeonidaLog_1;
extern char * aFUS;
extern char * aPreviousLineXU;
extern char * aBoot;
extern int log_file_handle;  // handle of the open menu log, negative when closed
extern int64 long_2ce9a0;
extern int64 (*log_guard_function)(uint64, uint64, uint64, uint64);  // system function used when writing log lines
extern uint8 file_rename_function;  // pointer to the system file rename function
extern int64 (*data_2cec38)(uint64, uint64, int64);
extern char log_byte_2d199c;
extern int64 log_long_2d19a0;
extern int log_int_2d19a8;
extern int log_line_count;  // count of log lines written
extern int log_queue_lock;  // spin lock of the log queue
extern int log_queue_write_index;  // next position written in the log queue
extern int log_queue_read_index;  // next position read from the log queue
extern uint8 log_queue_lines[8192];  // queue of 64 log lines of 128 bytes
extern int log_flush_requested;  // flag exchanged when flushing the log
extern char has_log_been_flushed;  // byte set by the log flush
extern int log_bytes_written;  // running total added on each log flush

// ---- Main Loop ----
extern uint8 loc_19A4C;
extern uint8 loc_44001;
extern uint8 main_loop_data_2227a0;
extern char * main_loop_pointer_23eec0;
extern uint8 data_23ef60;
extern uint8 data_23efe0;
extern int128 main_loop_block_2417a0;
extern Vec256 main_loop_block_244ac0;
extern Vec256 main_loop_block_2450a0;
extern Vec256 main_loop_block_245200;
extern char * aNOTheGameGetsI;
extern char * aFreezeClockDAt;
extern char * aWideMapXOnXZoo;
extern char * aRadioVolumeDDP;
extern char * aHookAcqXOursXC;
extern char * aHookImgXOursXC;
extern char * aHookPadXOursXC;
extern char * aImgXCtrlXExtXH;
extern char * aRiOnWavePlayer;
extern char * aNSavedOnceItHa;
extern char * aRiLevelStation;
extern char * aClockXXGuardsU;
extern char * aRi1sSourcesDCa;
extern char * aSettingsXUU;
extern char * aSoftSwapPlaysL;
extern char * aSettingsUNumbe;
extern char * aThisHotkeySRow;
extern char * aDataSDDS;
extern char * aLoaderFlagsXFu;
extern char * aDataDataBinSum;
extern char * aNoAnswer;
extern char * aNoAnswerFromTh;
extern char * aReadFailedErrn;
extern char * aFirstPerson_0;
extern char * a120HzIsOn;
extern char * aPressEaten;
extern char * aRiWavePlayerTa;
extern char * aDiffersTablesO;
extern char * aTvtViewFactory;
extern char * aFpsModeOff;
extern char * aOldLoaderResta;
extern char * a120HzCloseTheG;
extern char * a120HzStaysOnUn;
extern char * a720pNeedsAnUnl;
extern char * aWeatherFixClas;
extern char * aPadHistoryOffD;
extern char * aPressPassed;
extern char * aHotkeysSavedFi;
extern char * aHotkeysCustomF;
extern char * aMenuOpenTheEdi;
extern char * aGyroAim60Frame;
extern char * aGyroFly60Frame;
extern char * aGyroSteer60Fra;
extern char * aRiStationXCloc;
extern char * aBuildSGameProf;
extern char * aUnknown;
extern char * aHbScriptUAcqUO;
extern char * aBlipEmojiFireL;
extern char a1379793[10];
extern char * a120HzThisDispl;
extern char * aTvtViewDXForTe;
extern char * aFpsModeUOnGame;
extern char * aTvtStateUUTvsO;
extern char * aFirstPersonOnF;
extern char * aLeonidaHotkeys;
extern char * aDataResidentTa;
extern char * aTvtTvXOffLeoni;
extern char * aLeonidaMenuHid;
extern char * aOffOtherFpsPat;
extern char * aLeonidaActions;
extern char * aCloseGameFixFr;
extern char * aDataResidentTa_0;
extern char * aLeonidaMenuV08;
extern char * aReadyLockedCod;
extern char * a40FpsNeeds120H;
extern char * aFirstPersonInV;
extern char * aHotkeyS;
extern char * aLeonidaOpenMen;
extern uint64 data_2b9930[2714];
extern uint8 main_loop_data_2c1300[32];
extern uint8 main_loop_data_2c1470;
extern uint8 main_loop_data_2c14b0;
extern uint8 main_loop_data_2c14bc;
extern uint8 main_loop_data_2c14c0;
extern uint8 main_loop_data_2c14d0;
extern uint8 main_loop_data_2c14e0;
extern uint8 main_loop_data_2c14ec;
extern int main_loop_int_2cb880;
extern int main_loop_int_2cb884;
extern int menu_delay_setting;  // number setting up to 400 shown in the menu
extern int64 packed_pad_state;  // pad buttons and sticks packed into one value
extern int main_loop_int_2cb96c;
extern int main_loop_int_2cb970;
extern int main_loop_int_2cb974;
extern int main_loop_int_2cb978;
extern int main_loop_int_2cb97c;
extern int main_loop_int_2cb988;
extern int main_loop_int_2cb98c;
extern int previous_controller_mode;  // last value noted to see a change
extern uint32 main_loop_data_2cb994;
extern uint32 main_loop_data_2cb998;
extern uint32 main_loop_data_2cb99c;
extern int main_loop_int_2cb9a4;
extern int main_loop_int_2cb9cc;
extern int main_loop_int_2cb9d0;
extern int main_loop_int_2cb9d4;
extern uint8 previous_shortcut_keys;  // copy of the shortcut key table to see changes
extern int main_loop_int_2cb9f0;
extern int main_loop_int_2cba08;
extern int main_loop_int_2cba0c;
extern int64 loader_arguments;  // pointer passed to the start of the menu
extern int64 main_loop_long_2ce9b0;
extern int main_loop_int_2ce9b8;
extern int64 bad_pointer_record;  // data of a caught bad pointer to be logged
extern int has_integrity_block_override;  // set together with the failure flag by checks
extern int is_video_flag_bit21_enabled;  // switch taken from bit 21 of a packed setting
extern int64 menu_image_hook_target;  // address the menu image draw hook is placed on
extern int64 (*main_loop_long_2cebd0)(void);
extern int main_loop_int_2cebd8;
extern int main_loop_int_2cebdc;
extern int main_loop_int_2cebe0;
extern int main_loop_int_2cebe4;
extern char main_loop_byte_2cebe8;
extern int64 original_pad_read;  // original function called by the pad read hook
extern int64 (*main_loop_data_2cebf8)(uint64, uint64, uint64);
extern int main_loop_int_2d0de4;
extern int startup_delay_frames;  // countdown in the main tick
extern uint8 main_loop_data_2d0df0;
extern int int_2d19bc;
extern uint8 protected_block_key[32];  // key bytes used to decrypt the protected block
extern int third_custom_station_id;  // station id remembered by the radio update
extern char is_drone_tick_requested;  // set in the main tick for the drone view
extern char main_loop_byte_2df3ac;
extern int data_shared_sequence;  // sequence word written around shared data
extern int main_loop_int_2df3bc;
extern int main_loop_int_2df3c0;
extern int game_script_call_count;  // counter raised before many calls in features
extern int is_flight_overlay_wanted;  // set by the sky flight for the main tick
extern int main_loop_int_2ec090;
extern int main_loop_int_2ecd78;
extern int main_loop_int_2ecd7c;
extern uint8 data_2ed8c0;
extern int spooner_requested_button_bits;  // button bits posted by spooner for the main loop
extern int spooner_activity_flags;  // activity word read by the main loop
extern int spooner_dpad_input_word;  // saved pad value per tick read by spooner
extern int spooner_pressed_button_bits;  // button bits tested bit by bit in spooner
extern int main_loop_int_2ee0f8;
extern int main_loop_int_2ee134;
extern int int_2ee27c;
extern int main_loop_int_2eee30;
extern int main_loop_int_2eee34;
extern int is_radio_pad_blocked;  // radio flag checked in the pad hook
extern int32 data_2f2ae0[8];
extern int media_selected_item;  // selected item index compared with page rows
extern int int_2f2c2c;
extern int int_2f3ae0;
extern int dive_blend_set_at;  // nonzero stamp compared with clock in pad hook
extern int free_camera_input_override;  // allows free camera movement while spooner is on
extern char main_loop_byte_2f46e8;
extern int main_loop_int_2f4708;
extern int queued_pad_action;  // value saved by menu option, run by pad hook
extern int queued_vehicle_action_at;  // clock value saved by a menu option
extern int int_2f5af4;
extern int is_rewind_requested;  // flag set by pad hook and taken by rewind
extern int main_loop_int_2f63ec;
extern int main_loop_int_2f63f0;
extern int is_display_pad_bit_on;  // lowest pad state bit used for display feature
extern int main_loop_int_2f649c;
extern int main_loop_int_2f64a0;
extern int main_loop_int_2f64ac;
extern int64 main_loop_int_2f64f8;
extern int main_loop_int_2f6504;
extern int is_pad_bit_26_on;  // pad state bit compared with saved state
extern int is_pad_bit_eight_on;  // pad state bit 8, tested in the pad hook
extern int int_2f6854;
extern int int_2f6894;
extern int hotkey_toggle_value;  // row bound value also checked by pad hook
extern int64 position_record_list;  // pointer to 16-byte records used by options
extern int forced_values_source;  // saved value used when reapplying forced values
extern int int_2f9158;
extern int surface_effect_active_at;  // clock value of the last effect update
extern int main_loop_int_2ff7a0;
extern int pad_hook_handle_value;  // input value compared to detect a change
extern int main_loop_int_300014;
extern int main_loop_int_300018;
extern int forced_pad_stick_value;  // nonzero value written over pad input
extern char main_loop_byte_300020;
extern int main_loop_int_300024;
extern int main_loop_int_300034;
extern int is_recent_game_event;  // true within 20 ticks of a saved time
extern uint8 main_loop_data_300040;
extern int main_loop_int_301e44;
extern char main_loop_byte_301e48;
extern uint8 * background_image_hash_input;  // image bytes hashed in steps
extern uint8 * main_loop_data_301ef0;
extern int next_random_event_at;  // clock value plus a random delay
extern int main_loop_int_301f8c;
extern int random_event_counter;  // counter advanced for timed events
extern int main_loop_int_301f94;
extern int main_loop_int_301f98;
extern char main_loop_byte_301f9c;
extern uint8 main_loop_data_301fa0;
extern int64 menu_audio_mixer_callback;  // address of mix_menu_audio
extern int64 pad_hook_shared_pointer;  // pointer checked before a periodic task
extern char main_loop_byte_3025a0;
extern char main_loop_byte_3025a4;
extern char main_loop_byte_302854;
extern int main_loop_int_302858;
extern char main_loop_byte_30285c;
extern char main_loop_byte_30285d;
extern int main_loop_int_302860;
extern uint32 main_loop_data_302864[3];
extern uint32 main_loop_data_302870[4];
extern int64 main_loop_long_302880;
extern char main_loop_byte_302888;
extern int64 main_loop_long_302890;
extern int64 main_loop_long_302898;
extern int64 main_loop_long_3028a0;
extern int64 main_loop_long_3028a8;
extern int64 main_loop_long_3028b0;
extern int64 main_loop_long_3028b8;
extern char main_loop_byte_3028c0;
extern char main_loop_byte_3028c1;
extern char main_loop_byte_3028c4;
extern int main_loop_int_3028c8;
extern int main_loop_int_3028cc;
extern int main_loop_int_3028d0;
extern int main_loop_int_3028d4;
extern int main_loop_int_3028d8;
extern int main_loop_int_3028dc;
extern int main_loop_int_3028e0;
extern int main_loop_int_3028e4;
extern int main_loop_int_3028e8;
extern char main_loop_byte_3028f0;
extern int main_loop_int_302900;
extern int main_loop_int_302904;
extern int main_loop_int_302910;
extern char main_loop_byte_302914;
extern uint8 main_loop_data_302918;
extern uint8 main_loop_data_30297c;
extern int display_feature_state;  // last value of a display feature check
extern int main_loop_int_3029e4;
extern int int_3029e8;
extern int64 main_loop_long_3029f0;
extern int main_loop_int_3029f8;
extern int main_loop_int_3029fc;
extern int main_loop_int_302a00;
extern int main_loop_int_302a04;
extern int main_loop_int_302a08;
extern uint64 * main_loop_data_302a10;
extern int64 main_loop_long_3030a0;
extern int64 heap_range_start;  // base address of the valid heap range
extern int64 heap_range_size;  // size of the valid heap range
extern int64 main_loop_long_3030b8;
extern int pad_hook_next_run_at;  // clock value plus delay for a pad hook task
extern int main_loop_int_3030c4;
extern int64 main_loop_long_3030c8;
extern int main_loop_int_303574;
extern int main_loop_int_303578;
extern char main_loop_byte_30357c;
extern int main_loop_int_303580;
extern int main_loop_int_303584;
extern int main_loop_int_303588;
extern int main_loop_int_30358c;
extern int main_loop_int_303590;
extern int pad_press_time_us;  // microsecond time of a tracked button press
extern int pad_held_high_bit;  // flag from bit 7 of a pad value
extern int main_loop_int_30359c;
extern int main_loop_int_3035a0;
extern int main_loop_int_3035e4;
extern char main_loop_byte_3035e8;
extern char main_loop_byte_3035ec;
extern int main_loop_int_3035f0;
extern int main_loop_int_3035f4;
extern uint8 main_loop_data_303600;
extern uint8 main_loop_data_303610[4];
extern char favourite_slot_marker;  // byte written per slot setting
extern uint8 main_loop_data_303615[3];
extern uint8 main_loop_data_303618;
extern uint8 favourite_saved_entries;  // stored copy of slot targets to detect changes
extern uint8 favourite_saved_values;  // stored copy of slot values to detect changes
extern uint8 main_loop_data_303670;
extern int main_loop_int_303730;
extern int main_loop_int_303734;
extern int main_loop_int_303738;
extern uint8 main_loop_data_303740;
extern uint8 main_loop_data_3037f0;
extern int pad_hook_message_text;  // text buffer filled in the pad hook
extern uint8 main_loop_data_303850;
extern uint8 main_loop_data_3038c8;
extern int64 long_303908;
extern Vec256 main_loop_block_30b970;
extern Vec256 main_loop_block_30b990;
extern Vec256 pad_hook_action_bits;  // cleared block whose bits go to spooner input
extern Vec256 main_loop_block_30b9d0;
extern int main_loop_int_30ba08;
extern int pad_held_release_mask;  // buttons still held that stay blocked
extern int main_loop_int_30ba10;
extern int main_loop_int_30ba14;
extern int main_loop_int_30ba18;
extern int main_loop_int_30ba1c;
extern int main_loop_int_30ba20;
extern int main_loop_int_30ba24;
extern int main_loop_int_30ba28;
extern int main_loop_int_30ba2c;
extern int main_loop_int_30ba30;
extern int main_loop_int_30ba34;
extern int main_loop_int_30ba38;
extern int main_loop_int_30ba3c;
extern uint8 main_loop_data_30ba40;

// ---- Math ----
extern int128 math_block_242230;
extern uint8 math_data_272e90;
extern uint8 math_data_27d980;
extern int vehicle_mod_random_state;  // state of the random numbers for vehicle upgrades
extern int random_float_state;  // state of the float random generator
extern int64 random_number_state;  // state of the random number generator
extern int outfit_random_state;  // state of the random numbers for outfits
extern int math_int_30e870;

// ---- Memory ----
extern char * aKnn;
extern uint8 data_2cb1a0;
extern int int_2ce8b0;
extern int64 long_2ed8a8;
extern int memory_int_2ed8b0;
extern int patched_pointer_index;  // loop index while restoring patched pointers
extern uint64 data_2ef290[128];
extern int patched_pointer_remaining;  // remaining count of patched pointers
extern uint8 data_2ef6a0;
extern uint8 saved_settings_values;  // values restored by restore_saved_settings

// ---- Menu Draw ----
extern uint8 loc_1D8BC;
extern uint8 loc_41025;
extern uint8 loc_7A120;
extern uint8 loc_92EF0;
extern uint8 loc_92F00;
extern uint8 loc_92FF0;
extern uint8 loc_930B0;
extern uint8 loc_931E8;
extern uint8 loc_952B0;
extern uint8 loc_952CC;
extern uint8 loc_102029;
extern uint8 loc_153B3C;
extern uint64 menu_draw_data_2227c0[4];
extern uint8 data_225d50;
extern char * menu_draw_pointer_225d58;
extern uint8 data_225d74;
extern uint8 unk_22D3EE;
extern uint8 * menu_draw_pointer_23a020;
extern uint8 * menu_draw_pointer_23b680;
extern char * menu_draw_pointer_23ee20[7];
extern uint8 * menu_draw_pointer_23f9d0;
extern uint8 * menu_draw_pointer_23fa10;
extern char * menu_draw_pointer_23fa38;
extern char ** menu_draw_pointer_23fa80;
extern uint8 * menu_draw_pointer_23faf0;
extern uint8 menu_draw_data_240454[4];
extern int menu_draw_int_240b50;
extern uint8 menu_draw_data_240cb0;
extern double menu_draw_data_240dd0[2];
extern double data_240f30[2];
extern uint8 menu_draw_data_240f50;
extern uint8 menu_draw_data_240f70;
extern double menu_draw_data_241000[2];
extern uint8 menu_draw_data_241090;
extern uint8 menu_draw_data_2410a0;
extern uint8 menu_draw_data_241110;
extern uint8 menu_draw_data_241120;
extern uint8 menu_draw_data_241180;
extern double menu_draw_data_241210[2];
extern uint8 menu_draw_data_2412b0;
extern uint64 menu_draw_data_2412f0[2];
extern uint8 menu_draw_data_241320;
extern uint8 menu_draw_data_2413f0;
extern double menu_draw_data_241570[2];
extern double menu_draw_data_241580[2];
extern double menu_draw_data_241590[2];
extern float menu_draw_data_2415c0[8];
extern uint8 menu_draw_data_241630;
extern uint8 menu_draw_data_241650;
extern uint32 menu_draw_data_241670[4];
extern double menu_draw_data_2416b0[2];
extern uint8 menu_draw_data_241880;
extern double menu_draw_data_241930[2];
extern uint8 menu_draw_data_2419a0;
extern double menu_draw_data_2419d0[2];
extern uint8 menu_draw_data_241a40;
extern double menu_draw_data_241a50[2];
extern uint8 menu_draw_data_241aa0;
extern double menu_draw_data_241ae0[2];
extern uint8 menu_draw_data_241be0;
extern uint8 menu_draw_data_241c70;
extern double data_241d60[2];
extern uint8 menu_draw_data_241db0[16];
extern int128 menu_draw_block_241f90;
extern double menu_draw_data_241fa0[2];
extern double data_241fd0[2];
extern double menu_draw_data_242060[2];
extern double menu_draw_data_242070[2];
extern double menu_draw_data_242080[2];
extern uint8 menu_draw_data_2420e0;
extern double menu_draw_data_242140[2];
extern uint8 menu_draw_data_2421d0;
extern uint8 menu_draw_data_2421e0;
extern uint32 menu_draw_data_242240[4];
extern double menu_draw_data_242310[2];
extern double menu_draw_data_242510[2];
extern uint8 menu_draw_data_2425f0;
extern uint8 menu_draw_data_242600;
extern double menu_draw_data_242650[2];
extern uint8 menu_draw_data_2438b0;
extern uint8 menu_draw_data_243908;
extern uint8 menu_draw_data_244000;
extern Vec256 block_244ee0;
extern int64 menu_draw_data_245360[4];
extern Vec256 menu_draw_block_245420;
extern Vec256 block_2454c0;
extern uint8 *__ptr32 * jpt_C0E1E;
extern char aLeonidaTimedHe[43];
extern char * aCrossStartsThe;
extern char * aR2TakesOffWith;
extern char * aAMissionSLookO;
extern char * aVi2getherSLook;
extern char * aTooFarLookOnly;
extern char * aInUseLookOnly;
extern char * aHotkey;
extern char * aSteady;
extern char aNotNowWrongInG[35];
extern char * aXx;
extern char * aRwheelPromptsT;
extern char * aSetchildindex;
extern char * aGetchildindex;
extern char * aRvdsNativeSubt;
extern char * aIconsDDAfterUP;
extern char * aWlfAtlasTextur;
extern char aXX[13];
extern char * aBatteryLowLand;
extern char * aSearchTheMenu;
extern char * aSelfMenu;
extern char * aRowGlyphDClass;
extern char * aNext_0;
extern char * aAdjust;
extern char * aCoast;
extern char * aTilt;
extern char * aHoldToExit;
extern char aLeftRight_0[13];
extern char aChangedByTheGa[26];
extern char aL3Left[10];
extern char * aFt;
extern char aInputicontarge[16];
extern char * aSelect;
extern char aAimAt[7];
extern char * aAddchildat;
extern char * a10Rows;
extern char * aPrevious_0;
extern char * aLnrwprompts;
extern char * aOverlayUFpsFra;
extern char * aLnvehratings;
extern char * aLnwlnames;
extern char aL1R1Categories[21];
extern char * aPeds;
extern char * aLnrvatlas;
extern char * aFiltersS;
extern char * aArtDGenUS;
extern char * aTvtS;
extern char * aCimgPlayerTile_0;
extern char * aPickColour;
extern char * aFaster;
extern char * aCenter;
extern char * aFlashFiltersDr;
extern char aSelectAPersonI[31];
extern char * aAlphamultiplie;
extern char * aFlashDisplayLo;
extern char aCrystalClear[14];
extern char * aStormBar;
extern char * aGroup;
extern char * aStep;
extern char * aTurn;
extern char * aDirection;
extern char * aVersion;
extern char * aLnrvtoasticon;
extern char * aLeavingTheTrai;
extern char * aTakingTheTrain;
extern char * aCimgIn;
extern char * aNoReasonGiven;
extern char * aHungerStatusSt;
extern char * aOpen;
extern char aActivateSandev[21];
extern char * aFan;
extern char * aConfirm;
extern char * aWwwSemjasesCom;
extern char * aItem_0;
extern char * a025M;
extern char * a1M;
extern char * aScroll;
extern char * aRoll;
extern char * aStormPill;
extern char * aOriginal;
extern char * aMask;
extern char * aBack_0;
extern char * aHealth;
extern char * aTextwidth;
extern char * aLnrvdeath;
extern char * aSearch;
extern char * aCoasting;
extern char * aRising;
extern char * aFalling;
extern char * aWatching;
extern char * aRecharging;
extern char * aReturnHomeLand;
extern char * aTheGroundHereI;
extern char * aStormEye;
extern char * aFavorite;
extern char * aUpdate;
extern char * aReverse;
extern char * aBackClose;
extern char * aParadise;
extern char * aPrecise;
extern char * aCimgPlayerTile;
extern char * aTvtFrameImageU_0;
extern char * aArtDTextureXNo;
extern char * aColourPickerNo;
extern char * aMultiline;
extern char * aFine;
extern char * aResume;
extern char * aLinestyle;
extern char * aAngle;
extern char aInvisible[10];
extern char * aChange;
extern char * aStormEdge;
extern char * aStormBadge;
extern char * aHexCode;
extern char * aForward;
extern char * aHungerPlayerSt;
extern char * aFound_0;
extern char aSpawnEntityInt[24];
extern char * aHold;
extern char * aArtXReleased;
extern char * aBlurLoad;
extern char * aBlurInitLoader;
extern char * aVrRatingsBoxD;
extern char * aMinimapShapeDO;
extern char * aV2gPlayerListM;
extern char * aBlurOnCountD;
extern char * aBlurOffCountD;
extern char * aAlpha;
extern char aThemeSavedGuiD[31];
extern char * aHpa;
extern char aInputScript[19];
extern char * menu_draw_text_25d5af;
extern char * menu_draw_text_25d5b1;
extern char * aZ;
extern char aRemovePlacedFx[17];
extern char * aGpu;
extern char * aCpu;
extern char * aTips;
extern char a40Fps[7];
extern char * aNoActiveStorms;
extern char * aDoppler;
extern char * aCollectionTrac;
extern char * aTornado;
extern char * aCombo;
extern char aGreen[6];
extern char * aTropicalStorm;
extern char * aStall;
extern char * aNoScriptHook;
extern char * aApproaching;
extern char * menu_draw_text_25dbc0;
extern char * aFfffff;
extern char * a88daff;
extern char * a70a8ff;
extern char * aE080ff;
extern char * aFf956f;
extern char * aFfa51f;
extern char * aPressure;
extern char * aScore;
extern char * aOffline;
extern char * aHurricane;
extern char * aFootage;
extern char * aWind;
extern char * aBailed;
extern char * aFf5a4d;
extern char * aC;
extern char * aSnapmatic;
extern char * aF2f5fb;
extern char * aF1f6fa;
extern char * a6cff7a;
extern char * aGtFont;
extern char * aGtGtFont;
extern char aFont[9];
extern char * aFontBr;
extern char * aI;
extern char aIV08I[12];
extern char * aColorE6e6e6;
extern char * aFontFontColorF;
extern char * aFontColor5db6e;
extern char aPAlignCenterFo_2[66];
extern char aSpawnedSomeLef[47];
extern char * aImg01936745589;
extern char * aFf7279;
extern char aV08[7];
extern char * a77e3b7;
extern char * aA9b6c6;
extern char * aF2c866;
extern char * aImg01936745606;
extern char * a4fd9b4;
extern char * aImg01936745604;
extern char * aStormEdge2;
extern char * aE4eaf2;
extern char * a62d9f2;
extern char * aImg01936745602;
extern char * a102;
extern char * aFfca61;
extern char * aF0f0f0;
extern char * aE0e0e0;
extern char * aC4c8d0;
extern char * a0;
extern char * aFfe070;
extern char * aFf5a50;
extern char * aFf5050;
extern char * aFfa040;
extern char * aImg01936745600;
extern char * aImg0;
extern char aRevealingTheMa[44];
extern char * aArtCoverXUpTex;
extern char * aOverlayPedsDUU;
extern char * aReturnHomeClim;
extern char * aReturningHomeM;
extern char * aArtDGenUPainte;
extern char * aRvSyncTickStop;
extern char * aM;
extern char * aFontColor_1;
extern char aFontColor[15];
extern char * aSize28Color;
extern char * aVisitOurWebsit;
extern char * aCross;
extern char * aSquare;
extern char * aCircle;
extern char * menu_draw_text_26541b;
extern char * aCat;
extern char aDPadLR[11];
extern char * menu_draw_text_265439;
extern char * aG;
extern char * aTriple;
extern char * aDouble;
extern char * aB;
extern uint8 * menu_draw_data_265456;
extern char * aFont_1;
extern char * aLt_0;
extern char * aGt;
extern char * aRefusal;
extern char aOff[9];
extern char * aR3;
extern char * text_2655f9;
extern char * aLive_0;
extern char * menu_draw_text_2656f0;
extern char * menu_draw_text_265702;
extern char online_session_text_26570a[9];
extern char aAaaaaaaceeeeii[193];
extern char aRelationshipfe[27];
extern uint32 menu_draw_data_277df0[8];
extern char aDPadUp[9];
extern uint8 unk_2A2A2A;
extern uint8 data_2bee30[992];
extern uint8 menu_draw_data_2c4220;
extern uint8 menu_draw_data_2c4260;
extern uint8 menu_draw_data_2c42b0;
extern uint16 menu_draw_data_2c42ec[7];
extern uint8 menu_draw_data_2c42fa[22];
extern Vec256 menu_draw_block_2c43e0;
extern Vec128 menu_draw_data_2c4410[3];
extern uint8 menu_draw_data_2c45b8;
extern uint8 menu_draw_data_2c45bb;
extern uint8 menu_draw_data_2c45be[18];
extern uint8 menu_draw_data_2c45d0;
extern uint8 menu_draw_data_2c45f0;
extern uint32 menu_draw_data_2c4620[8];
extern uint8 menu_draw_data_2c4640;
extern int menu_draw_data_2c4674[7];
extern uint8 menu_draw_data_2c49a4[28];
extern uint8 menu_draw_data_2c49c0;
extern uint32 menu_draw_data_2c4c40[6];
extern int menu_draw_data_2c4c58[8];
extern int menu_draw_data_2c4c78[5];
extern int menu_draw_data_2c4c8c[3];
extern int menu_draw_data_2c4c98[6];
extern uint8 menu_draw_data_2c540d[7];
extern uint8 menu_draw_data_2c5414;
extern uint8 menu_draw_data_2c5430;
extern uint8 menu_draw_data_2c5460;
extern uint8 menu_draw_data_2c54d4;
extern uint32 menu_draw_data_2c54e0[9];
extern uint8 menu_draw_data_2c5504;
extern uint8 menu_draw_data_2c5510;
extern uint8 menu_draw_data_2c5660;
extern uint8 menu_draw_data_2c595c;
extern uint8 data_2c5b20;
extern uint8 data_2c5b68;
extern char menu_draw_data_2c5c30[32];
extern char menu_draw_data_2c5c50[24];
extern int int_2c9014;
extern int int_2c9024;
extern int zombie_count_setting;  // number setting of the chaos peds, shown in the menu
extern int ped_health_setting;  // large number setting of the ped options
extern int ped_armor_setting;  // large number setting of the ped options
extern int selection_box_color_index;  // color or target index of the box drawn, -1 for none
extern int int_2ca920;
extern int menu_draw_int_2ca924;
extern int int_2cb3f8;
extern int accent_color_secondary;  // second accent color used while drawing the menu
extern int64 menu_pixel_scale;  // factor from layout units to screen pixels
extern int64 screen_stage_height;  // layout size used to convert screen to stage
extern int128 screen_stage_width;  // layout width used to place and convert coordinates
extern int64 menu_first_row_position;  // y position of the first option row
extern int128 menu_row_height;  // layout row height, pair of doubles
extern int64 menu_stage_scale;  // layout value passed to stage conversion
extern int128 menu_content_width;  // width values of the menu panel
extern int64 menu_left_edge;  // x position where the menu starts
extern int64 menu_layout_revision_value;  // layout value compared to redraw the menu
extern int64 menu_side_padding;  // horizontal padding of the menu panel
extern int64 menu_right_edge;  // x position of the menu right side
extern int64 panel_side_width;  // extra width of the panel side bounds
extern int128 menu_scale_factors;  // scale pair computed from the screen size
extern int64 menu_border_thickness;  // layout size converted to pixels for drawing
extern int64 menu_header_height;  // layout value of the header area
extern int64 menu_row_top_offset;  // extra offset added to row top positions
extern int menu_draw_int_2cb868;
extern uint8 option_shortcut_keys;  // shortcut key table of the options
extern int is_theme_header_art_shown;  // whether header art of the theme is drawn
extern int menu_draw_int_2cb8a0;
extern int is_emote_wheel_open;  // whether the emote wheel is shown
extern int menu_draw_int_2cb9bc;
extern int menu_refresh_flags;  // bits saying which menu parts must be redrawn
extern int is_flash_menu_ready;  // whether the flash menu root exists
extern int menu_draw_int_2cba18;
extern int menu_draw_int_2cba1c;
extern char * aImg01936745590;
extern int menu_scroll_smoothness;  // setting from 10 to 95
extern int menu_animation_speed;  // setting from 10 to 95 used by list and chrome
extern int highlight_pulse_width;  // number used by the option row effect, default 40
extern int accent_color_primary;  // accent color used while drawing the menu
extern int is_video_theme_playing;  // whether theme video or preview content is active
extern uint8 menu_draw_data_2cba70;
extern int64 menu_draw_long_2cbbc0;
extern char menu_draw_byte_2cbbe4;
extern int menu_draw_int_2cbbf0;
extern int menu_draw_int_2cbd94;
extern uint8 * menu_draw_pointer_2cc0f8;
extern uint8 menu_draw_data_2cc108;
extern int menu_draw_int_2cc120;
extern uint8 * menu_draw_pointer_2cc288;
extern uint8 menu_draw_data_2cc298;
extern int menu_draw_int_2cc2b0;
extern uint8 * menu_draw_pointer_2cc748;
extern uint8 menu_draw_data_2cc758;
extern int menu_draw_int_2cc8d8;
extern int menu_draw_int_2cc8dc[];
extern int menu_draw_int_2cc8e0;
extern int menu_draw_int_2cc908;
extern uint8 menu_draw_data_2cc930;
extern uint8 * menu_draw_pointer_2cc950;
extern Vec256 menu_draw_block_2cc960;
extern uint8 * menu_draw_pointer_2ccae0;
extern uint8 menu_draw_data_2ccaf0;
extern uint8 * menu_draw_pointer_2ccc70;
extern uint8 menu_draw_data_2ccc80;
extern uint8 * menu_draw_pointer_2cce00;
extern uint8 menu_draw_data_2cce10;
extern int menu_draw_int_2cce28;
extern char menu_draw_byte_2ccf84;
extern uint8 * menu_draw_pointer_2ccf90;
extern uint8 menu_draw_data_2ccfa0;
extern int menu_draw_int_2ccfb8;
extern uint8 * menu_draw_pointer_2cd120;
extern uint8 menu_draw_data_2cd130;
extern int menu_draw_int_2cd148;
extern int menu_draw_int_2cd2b0;
extern int hover_preview_row;  // row the hover preview was made for, -1 for none
extern int menu_draw_int_2cd2bc;
extern int drawn_row_value;  // value of the row being drawn, used to dim suffixes
extern int menu_draw_int_2cd4f4;
extern int menu_draw_int_2cd510;
extern int menu_open_changed_frame;  // frame noted to delay actions for 60 frames
extern int int_2ce990;
extern int menu_draw_int_2cec78;
extern uint8 menu_draw_data_2d0f90;
extern int is_menu_open;  // whether the menu is shown
extern int menu_page_number;  // number of the menu page shown
extern int64 font_glyph_tables;  // font data, 3724 bytes per font
extern int64 text_font_data;  // font data used to measure and draw text
extern int is_game_input_blocked;  // state that stops camera, drone and other features
extern int64 draw_command_buffer;  // buffer of queued draw commands
extern int is_menu_in_alternate_style;  // switch that bypasses the selected theme
extern int int_2d8f00;
extern uint8 data_2dc6c0;
extern uint8 unk_2DC6C1;
extern int int_2e0de0;
extern int int_2e0de4;
extern uint8 menu_draw_data_2e8eac;
extern int esp_box_style;  // style value of the box being drawn
extern int draw_origin_x;  // screen x subtracted when drawing
extern int draw_origin_y;  // screen y subtracted when drawing
extern int64 box_world_position_xy;  // x and y of the world box anchor
extern int box_world_position_z;  // height of the world box anchor
extern int int_2f3828;
extern int int_2f382c;
extern int int_2f3944;
extern int64 long_2f3948;
extern int data_2f3950[3];
extern int int_2f3a80;
extern int int_2f3a88;
extern int int_2f43e0;
extern char byte_2f4408;
extern int int_2f440c;
extern int int_2f47bc;
extern int int_2f47c0[];
extern int int_2f47cc;
extern int int_2f47d0;
extern uint8 data_2f6168;
extern int64 long_2f618c;
extern int menu_draw_int_2f64b0;
extern int menu_draw_int_2f64f4;
extern int menu_draw_int_2f6500;
extern int int_2f651c;
extern int menu_draw_int_2f6520;
extern int menu_draw_int_2f6524;
extern int128 menu_draw_int_2f6528;
extern int menu_draw_int_2f6538;
extern int open_picture_setting_index;  // theme setting slot chosen in picture grid
extern uint8 menu_draw_data_2f6d90;
extern int menu_draw_int_2f6db0;
extern int64 description_scroll_time;  // time value of description panel animation
extern uint8 data_2fe090;
extern int int_2fe110;
extern int int_2fe114;
extern char byte_2fe118;
extern char byte_2fe119;
extern int is_menu_input_captured;  // menu is taking pad input from the game
extern int64 menu_draw_long_2ff454;
extern int menu_draw_int_2ff460;
extern int menu_draw_int_2ff464;
extern int menu_draw_int_2ff470;
extern int menu_draw_int_2ff474;
extern int64 menu_draw_long_2ff478;
extern int64 menu_draw_long_2ff480;
extern int64 menu_draw_long_2ff488;
extern uint8 menu_draw_data_2ff490;
extern uint8 menu_draw_data_2ff498;
extern uint8 menu_draw_data_2ff4d8;
extern int menu_draw_int_2ff4dc;
extern int menu_scroll_top_index;  // first visible row index of the option list
extern int is_menu_hidden_by_layout;  // nonzero hides menu panel and emote wheel
extern int64 menu_bitmap_object;  // object pointer used for menu drawing
extern int64 list_scroll_animation_offset;  // double offset of the scrolling option list
extern int menu_draw_int_30bb60;
extern int64 menu_draw_long_30bb68[];
extern int menu_draw_int_30bb70;
extern uint8 menu_draw_data_30bb78;
extern int menu_draw_int_30bb90;
extern Vec256 menu_draw_block_30bba8;
extern uint8 menu_draw_data_30bbd8;
extern uint8 menu_draw_data_30c058;
extern int menu_draw_int_30c070;
extern uint8 menu_draw_data_30c088;
extern uint8 menu_draw_data_30c0b8;
extern int menu_draw_int_30c0e8;
extern uint8 menu_draw_data_30c0f0;
extern uint8 menu_draw_data_30c120;
extern int menu_draw_int_30c150;
extern int64 button_glyph_objects[];  // flash objects of button icons per movie
extern int button_glyph_retry_at;  // clock value 300 ticks ahead for glyphs
extern char button_glyph_load_state;  // 1 loaded, -1 failed
extern int64 long_30c169;
extern uint8 menu_draw_data_30c538;
extern Vec256 button_glyph_used_slots;  // slot table of button icons, -1 means free
extern char button_glyph_count;  // number of button glyphs in use
extern int64 menu_draw_long_30d1c0;
extern int64 row_flag_object;  // address within menu bitmap for row flags
extern int64 row_spinner_object;  // address within menu bitmap for spinners
extern int64 menu_effect_objects;  // address of extra gradient and picture objects
extern int menu_layout_generation;  // counter packed into the frame layout key
extern uint8 menu_draw_data_30d1f0;
extern uint64 * menu_draw_data_30d280;
extern int64 menu_draw_long_30d290;
extern int menu_draw_int_30d520;
extern int menu_draw_int_30d524;
extern int menu_draw_int_30d528;
extern int menu_draw_int_30d52c;
extern int menu_draw_int_30d530;
extern int menu_draw_int_30d534;
extern char menu_draw_byte_30d538;
extern char menu_draw_byte_30d53c;
extern int menu_draw_int_30d540;
extern int menu_draw_int_30d544;
extern int menu_draw_int_30d548;
extern int menu_draw_int_30d564;
extern int highlight_last_scroll_top;  // scroll index seen by the last draw
extern int64 list_scroll_start_offset;  // scroll offset the animation starts from
extern char byte_30d578;
extern int menu_draw_int_30ddb0;
extern char menu_draw_byte_30ddb4;
extern char menu_draw_byte_30ddb5;
extern char menu_draw_byte_30ddbc;
extern char menu_draw_byte_30ddc4;
extern int64 menu_animation_time;  // seconds counter used by backdrop and footer
extern int64 highlight_horizontal_scale;  // factor for x positions of highlight and effects
extern int128 highlight_decay_values;  // two doubles that decay over time
extern int int_30de98;
extern char byte_30dea4;
extern uint8 visible_row_draw_records;  // table of drawn row records
extern int64 long_30e248;
extern uint8 highlight_gradient_style;  // gradient style of the selected row
extern uint8 menu_draw_data_30e288;
extern uint8 gradient_bitmap_cache;  // cache slots of painted gradients
extern int64 menu_draw_long_30e4f0;
extern int menu_draw_int_30e4f8;
extern int64 menu_draw_long_30e508;
extern int64 menu_draw_long_30e530;
extern int64 menu_draw_long_30e538;
extern int64 menu_draw_long_30e550;
extern int64 highlight_bitmap_object;  // bitmap used for the selection highlight
extern int menu_draw_int_30e568;
extern int menu_draw_int_30e56c;
extern int64 menu_draw_long_30e5a0;
extern int64 menu_draw_long_30e5a8;
extern int64 menu_draw_long_30e5b0;
extern int64 menu_draw_long_30e5b8;
extern int64 menu_draw_long_30e5c0;
extern int64 menu_draw_long_30e5c8;
extern int64 menu_draw_long_30e5d0;
extern int menu_draw_int_30e5d8;
extern int menu_draw_int_30e5dc;
extern int menu_draw_int_30e5e0;
extern int menu_draw_int_30e5e4;
extern int64 menu_draw_long_30e608;
extern Vec256 menu_panel_background_state;  // state block of the panel background
extern Vec256 menu_draw_block_30e670;
extern Vec256 menu_draw_block_30e690;
extern Vec256 menu_draw_block_30e6b0;
extern int64 menu_draw_long_30e6e0;
extern int64 menu_draw_long_30e6e8;
extern int64 menu_draw_long_30e6f0;
extern int64 menu_draw_long_30e6f8;
extern int64 menu_draw_long_30e700;
extern uint8 menu_draw_data_30e708;
extern uint8 menu_draw_data_30e738;
extern int menu_draw_int_30e750;
extern uint8 menu_draw_data_30e768;
extern int menu_draw_int_30e780;
extern uint8 menu_draw_data_30e798;
extern uint8 menu_draw_data_30e7c8;
extern int menu_draw_int_30e7e0;
extern int menu_draw_int_30e7f8;
extern int menu_draw_int_30e7fc;
extern char menu_draw_byte_30e800;
extern int menu_draw_int_30e808;
extern int is_emote_wheel_dimming_panel;  // set while the emote wheel is showing
extern int menu_draw_int_30e810;
extern int64 menu_draw_long_30e818;
extern int64 menu_draw_long_30e820;
extern int64 menu_draw_long_30e828;
extern int64 menu_draw_long_30e830;
extern int menu_draw_int_30e84c;
extern int64 menu_bitmap_scale;  // scale factor of the menu bitmap
extern int64 menu_draw_long_30e880[];
extern int64 menu_draw_long_30e888;
extern uint8 menu_draw_data_30e890;
extern uint8 menu_draw_data_30e980;
extern uint8 menu_draw_data_30e9b0;
extern int64 menu_draw_long_30e9e0;
extern int menu_draw_int_30e9e8;
extern char menu_draw_byte_30e9ec;
extern int64 menu_draw_long_30e9f0;
extern uint8 menu_draw_data_30e9f8;
extern uint8 menu_draw_data_30ea28;
extern uint8 menu_draw_data_30ea58;
extern int menu_draw_int_30ea70;
extern uint8 menu_draw_data_30ea88;
extern uint8 menu_draw_data_30eab8;
extern int menu_draw_int_30ead0;
extern uint8 menu_draw_data_30eae8;
extern uint8 menu_draw_data_30eb18;
extern uint8 menu_draw_data_30eb48;
extern int menu_draw_int_30eb78;
extern int menu_draw_int_30eb7c;
extern int menu_draw_int_30eb80;
extern int64 menu_draw_long_30eb88;
extern int16 menu_draw_short_30eb90;
extern uint8 menu_draw_data_30f270;
extern uint8 menu_draw_data_30f2a0;
extern uint8 menu_draw_data_30f2d0;
extern uint8 menu_draw_data_30f300;
extern uint8 menu_draw_data_30f330;
extern uint8 menu_draw_data_30f360;
extern uint8 menu_draw_data_30f390;
extern uint8 menu_draw_data_30f3c0;
extern uint8 menu_draw_data_30f3f0;
extern uint8 menu_draw_data_30f420;
extern uint8 menu_draw_data_30f450;
extern uint8 menu_draw_data_30f480;
extern uint8 menu_draw_data_30f4b0;
extern uint8 menu_draw_data_30f4e0;
extern uint8 menu_draw_data_30f510;
extern uint8 menu_draw_data_30f810;
extern uint8 menu_draw_data_30f840;
extern uint8 menu_draw_data_30f870;
extern uint8 menu_draw_data_30f8a0;
extern uint8 menu_draw_data_30f8d0;
extern uint8 menu_draw_data_30f900;
extern uint8 menu_draw_data_30f930;
extern uint8 menu_draw_data_30fd50;
extern uint8 menu_draw_data_30fd80;
extern uint8 menu_draw_data_30fe70;
extern int menu_draw_int_30fe88;
extern uint8 menu_draw_data_30fea0;
extern int menu_draw_int_30feb8;
extern int int_30fef8;
extern char byte_30fefc;
extern int menu_draw_int_30ff00;
extern int menu_draw_int_30ff04;
extern int menu_draw_int_30ff08;
extern int64 long_30ff10;
extern int64 menu_draw_long_311f70;
extern int64 menu_draw_long_311f78;
extern uint8 menu_draw_data_311fe8;
extern uint8 menu_draw_data_312018;
extern uint8 menu_draw_data_3121a9;
extern uint8 menu_draw_data_3123a9;
extern Vec256 menu_draw_block_3123d0;
extern Vec256 menu_draw_block_3123f0;
extern char menu_draw_byte_312438;
extern Vec256 menu_draw_block_312440;
extern Vec256 menu_draw_block_312460;
extern int menu_draw_int_3124a8;
extern Vec256 menu_draw_block_3124b0;
extern Vec256 menu_draw_block_3124d0;
extern Vec256 menu_draw_block_3124f0;
extern Vec256 menu_draw_block_312510;
extern Vec256 menu_draw_block_312530;
extern int menu_draw_int_316950;
extern int menu_draw_int_316954;
extern uint8 menu_draw_data_316990;
extern uint8 menu_draw_data_3169c0;
extern uint8 menu_draw_data_3169f0;
extern uint8 menu_draw_data_316a20;
extern uint8 menu_draw_data_316a50;
extern uint8 menu_draw_data_316a80;
extern uint8 menu_draw_data_316ab0;
extern uint8 menu_draw_data_316bd0;
extern uint8 menu_draw_data_316e70;
extern uint8 menu_draw_data_316ea0;
extern uint8 menu_draw_data_316ed0;
extern uint8 menu_draw_data_316f30;
extern uint8 menu_draw_data_316f60;
extern uint8 menu_draw_data_316f90;
extern int menu_draw_int_316fd8;
extern uint8 menu_draw_data_316ff0;
extern uint8 menu_draw_data_317050;
extern uint8 menu_draw_data_317200;
extern uint8 menu_draw_data_317230;
extern uint8 menu_draw_data_317260;
extern uint8 menu_draw_data_317290;
extern uint8 menu_draw_data_3172c0;
extern uint8 menu_draw_data_3172f0;
extern uint8 menu_draw_data_317320;
extern uint8 menu_draw_data_317350;
extern uint8 menu_draw_data_317380;
extern uint8 menu_draw_data_3173b0;
extern uint8 menu_draw_data_3173e0;
extern uint8 menu_draw_data_317410;
extern uint8 menu_draw_data_317440;
extern uint8 menu_draw_data_3174d0;
extern uint8 menu_draw_data_317500;
extern uint8 menu_draw_data_317530;
extern uint8 menu_draw_data_317560;
extern int128 menu_draw_block_3175f0;
extern int64 menu_draw_long_317600;
extern int menu_draw_int_3176e0;
extern int menu_draw_int_3176e4;
extern uint8 menu_draw_data_317a2c;
extern uint32 * menu_draw_data_317bd0;
extern int menu_draw_int_317c18;
extern int menu_draw_int_317c1c;
extern int64 menu_draw_long_317c20[];
extern uint8 menu_draw_data_317c28;
extern uint8 menu_draw_data_317c58;
extern uint8 menu_draw_data_317c88;
extern int menu_draw_int_317fe8;
extern int menu_draw_int_317fec;
extern int menu_draw_int_317ff0;
extern int menu_draw_int_317ff4;
extern int menu_draw_int_317ff8;
extern int menu_draw_int_317ffc;
extern int menu_draw_int_318000;
extern int128 menu_draw_block_318048;
extern Vec256 menu_draw_block_318120;
extern int menu_draw_int_318160;
extern int menu_draw_int_318164;
extern int64 menu_draw_long_318168;
extern int menu_draw_int_318188;
extern uint8 menu_draw_data_3181a0;
extern uint8 menu_draw_data_3181d0;
extern uint8 menu_draw_data_318290;
extern int menu_draw_int_318350;
extern int menu_draw_int_318354;
extern int menu_draw_int_318358;
extern int menu_draw_int_31835c;
extern int menu_draw_int_318364;
extern int menu_draw_int_318378;
extern int menu_draw_int_3183b0;
extern uint8 menu_draw_data_319798;
extern uint8 menu_draw_data_3197c8;
extern uint8 menu_draw_data_3198b8;
extern int menu_draw_int_319ba0;
extern int menu_draw_int_319ba4;
extern uint8 menu_draw_data_319bb0;
extern int menu_draw_int_319be0;
extern int menu_draw_int_319be4;
extern int menu_draw_int_319be8;
extern int menu_draw_int_319bec;
extern int menu_draw_int_319bf0;
extern char menu_draw_byte_319bf4;
extern uint32 menu_draw_data_319bf8[4];
extern int64 menu_draw_long_319c08;
extern int64 menu_draw_long_319c10;
extern int menu_draw_int_319c18;
extern int64 menu_draw_long_319c20;
extern int64 menu_draw_long_319c28;
extern int64 menu_draw_long_319c30;
extern int64 menu_draw_long_319c38;
extern int menu_draw_int_319c40;
extern int menu_draw_int_319c78;
extern uint8 menu_draw_data_319cb8;
extern uint8 menu_draw_data_319ce8;
extern uint8 menu_draw_data_319d18;
extern uint8 menu_draw_data_319dd8;
extern uint8 menu_draw_data_319e08;
extern uint8 menu_draw_data_319e68;
extern uint8 menu_draw_data_319ef8;
extern uint8 menu_draw_data_319f28;
extern Vec256 menu_draw_block_31a198;
extern int menu_draw_int_31a1b8;
extern int menu_draw_int_31a1bc;
extern char menu_draw_byte_31a1c0;
extern int16 menu_draw_short_31a1c1;
extern int menu_draw_int_31a1c4;
extern int menu_draw_int_31a1c8;
extern int64 long_31a1e8;
extern int64 menu_draw_long_31a1f0;
extern Vec256 menu_draw_block_31a1f8;
extern int64 menu_draw_long_31a258;
extern int menu_draw_int_31a268;
extern int menu_draw_int_31a26c;
extern int menu_draw_int_31a270;
extern uint8 menu_draw_data_31a278;
extern int menu_draw_int_31a290;
extern uint8 menu_draw_data_31a2a8;
extern uint8 menu_draw_data_31a2d8;
extern uint8 menu_draw_data_31a308;
extern uint8 menu_draw_data_31a338;
extern uint8 menu_draw_data_31a368;
extern int menu_draw_int_31a380;
extern uint8 menu_draw_data_31a3c8;
extern int menu_draw_int_31a3e0;
extern int menu_draw_int_31a410;
extern int menu_draw_int_31a414;
extern int64 menu_draw_long_31a418;
extern int menu_draw_int_31a420;
extern uint8 menu_draw_data_31a428;
extern int menu_draw_int_31a5a8;
extern Vec256 menu_draw_block_31a5b0;
extern uint8 menu_draw_data_31a600;
extern uint8 menu_draw_data_31a660;
extern uint8 menu_draw_data_31a690;
extern uint8 menu_draw_data_31a6c0;
extern uint8 menu_draw_data_31a6f0;
extern uint8 menu_draw_data_31a720;
extern uint8 menu_draw_data_31a870;
extern char * menu_draw_data_31ae10;
extern int menu_draw_int_31b3b0;
extern uint8 menu_draw_data_31b3b8;
extern uint8 menu_draw_data_31b3c0;
extern uint8 menu_draw_data_31b480;
extern uint8 menu_draw_data_31b4b0;
extern int menu_draw_int_31b4bc;
extern uint8 menu_draw_data_31b4c0;
extern int menu_draw_int_31b550;
extern int menu_draw_int_31b5fc;
extern uint8 menu_draw_data_31b600;
extern int menu_draw_int_31b70c;
extern uint8 menu_draw_data_31c060;
extern uint8 menu_draw_data_31c090;
extern int menu_draw_int_31c0c0;
extern int menu_draw_int_31c0c4;
extern int menu_draw_int_31c0c8;
extern int menu_draw_int_31c0cc;
extern int menu_draw_int_31c0d0;
extern int menu_draw_int_31c0d4;
extern int menu_draw_int_31c0d8;
extern char menu_draw_byte_31c0dc;
extern int64 menu_draw_long_31c0e0;
extern uint8 menu_draw_data_31c120;
extern uint8 menu_draw_data_31c150;
extern uint8 menu_draw_data_31c180;
extern uint8 menu_draw_data_31c1b0;
extern uint8 menu_draw_data_31c1e0;
extern uint8 menu_draw_data_31c210;
extern uint8 menu_draw_data_31c270;
extern uint8 menu_draw_data_31c2a0;
extern uint8 menu_draw_data_31c2d0;
extern uint8 menu_draw_data_31c300;
extern uint8 menu_draw_data_31c330;
extern uint8 menu_draw_data_31c360;
extern uint8 menu_draw_data_31c390;
extern int menu_draw_int_31c3c0;
extern int menu_draw_int_31c3c4;
extern int menu_draw_int_31c3c8;
extern int menu_draw_int_31c3cc;
extern int64 menu_draw_long_31c3d0;
extern int menu_draw_int_31c3d8;
extern int menu_draw_int_31c3dc;
extern int menu_draw_int_31c3e0;
extern int menu_draw_int_31c3e4;
extern int menu_draw_int_31c3e8;
extern int64 menu_draw_long_31c3f0;
extern Vec256 menu_draw_block_31c3f8;
extern Vec256 footer_hint_text_line;  // software text line state of footer hints
extern double * menu_dirty_tiles;  // dirty tile data of the menu bitmap
extern int menu_draw_int_31c48c;
extern int64 menu_draw_long_31c490;
extern int menu_draw_int_31c498;
extern int64 menu_draw_long_31c4b8;
extern int menu_row_clip_offset;  // scaled and clipped row value of the frame
extern int64 long_31c4d0;
extern int64 menu_draw_long_31c4d8;
extern int menu_draw_int_31c4e0;
extern char menu_draw_byte_31c4f0;
extern uint8 menu_draw_data_31c4f1;
extern uint8 menu_draw_data_31c588;
extern int menu_draw_int_31c5b8;
extern int highlight_row_count;  // row value compared when resizing highlight
extern int menu_draw_int_31c5c0;
extern uint8 menu_draw_data_31c5d0;
extern int64 menu_draw_long_31c830;
extern int menu_draw_int_31c838;
extern int menu_draw_int_31c83c;
extern uint8 menu_draw_data_31c840;
extern uint8 menu_draw_data_31c870;
extern int64 menu_draw_long_31c888;
extern char menu_draw_byte_31c890;
extern char menu_draw_byte_31c8d8;
extern uint8 menu_draw_data_31c8f0;
extern int menu_draw_int_31cb4c;
extern int menu_draw_int_31cb50;
extern int hovered_row_preview;  // row preview value used by highlight
extern int64 highlight_text_width;  // double width the highlight is resized to
extern int64 menu_draw_long_31cf70;
extern int64 highlight_alpha_value;  // alpha of the row background
extern int64 menu_draw_long_31cf80;
extern int64 menu_draw_long_31cf88;
extern Vec256 scrollbar_drawn_row_bits;  // bit set of rows drawn by the scrollbar
extern int menu_draw_int_31cfc0;
extern int menu_draw_int_31cfc4;
extern int64 row_value_control_width;  // double width of the value control of a row
extern int64 row_value_control_position;  // double position of the row value control
extern char menu_draw_byte_31cfe0;
extern char * menu_draw_data_31d0d0;
extern uint8 * row_label_text_buffer;  // text buffer for an option row label
extern uint8 menu_draw_data_31d1b8;
extern uint8 menu_draw_data_31d1c0;
extern uint8 * row_value_text_buffer;  // text buffer for an option row value
extern int menu_draw_int_31d360;
extern int menu_draw_int_31d364;
extern int menu_draw_int_31d368;
extern int64 menu_draw_long_31d370;
extern uint8 * menu_draw_data_31d544;
extern uint8 * menu_draw_data_31d550;
extern int64 menu_draw_long_31d610;
extern int menu_draw_int_31d618;

// ---- Menu Effects ----
extern uint8 loc_3001C;
extern uint8 loc_30028;
extern uint8 loc_30428;
extern uint8 loc_3E5B4;
extern uint8 loc_3E61C;
extern uint8 loc_5BB88;
extern uint8 menu_effects_pointer_2253c0;
extern char * pointer_23e040[2];
extern uint8 menu_effects_data_240ca0;
extern double menu_effects_data_240cc0[2];
extern uint8 menu_effects_data_240db0;
extern double menu_effects_data_240eb0[2];
extern int128 block_240fa0;
extern uint8 menu_effects_data_241270;
extern uint8 menu_effects_data_241460;
extern uint8 menu_effects_data_241740;
extern uint8 menu_effects_data_241790;
extern uint8 menu_effects_data_241860;
extern uint8 menu_effects_data_241920;
extern uint32 menu_effects_data_241a00[4];
extern int128 block_241a30;
extern uint8 menu_effects_data_241bf0;
extern uint16 menu_effects_data_241da0[8];
extern uint8 menu_effects_data_241e60;
extern uint8 menu_effects_data_241e90;
extern uint8 menu_effects_data_241f70;
extern double data_242120[2];
extern int128 menu_effects_block_242370;
extern uint32 menu_effects_data_242540[4];
extern int128 menu_effects_block_242630;
extern float menu_effects_data_242768[2];
extern float menu_effects_data_242cd8[2];
extern float menu_effects_data_242da8[2];
extern uint8 data_242ee0;
extern uint8 menu_effects_data_243130;
extern uint32 menu_effects_data_2434e8[2];
extern uint8 menu_effects_data_2438a0;
extern uint8 menu_effects_data_243968;
extern uint32 menu_effects_data_243970[2];
extern uint8 menu_effects_data_243a60;
extern uint8 menu_effects_data_244270;
extern float menu_effects_data_244660[2];
extern uint32 menu_effects_data_2446d8[2];
extern uint64 menu_effects_data_2452c0[4];
extern char * aGotoandplay;
extern char * aFx5StartFxXHDD;
extern char * aTotalframes;
extern char * aCurrentframe;
extern char * aBlurReleasedCo;
extern char * aFxPendHDRemove;
extern char * aFx5PopsColDSca;
extern char * aFxPendHDGoneOw;
extern uint8 data_27d640;
extern uint8 data_27d658[24];
extern uint8 menu_effects_data_27d868;
extern uint8 menu_effects_data_27d880;
extern uint8 menu_effects_data_27d884;
extern uint8 menu_effects_data_27d8e8;
extern uint8 menu_effects_data_27d8f4;
extern uint8 menu_effects_data_27d900;
extern uint8 menu_effects_data_27d918;
extern uint8 data_27da0b[21];
extern uint8 menu_effects_data_27da20;
extern uint8 menu_effects_data_27e494;
extern uint8 menu_effects_data_27e4a0;
extern uint8 menu_effects_data_27e4ac;
extern uint8 menu_effects_data_27e4b8;
extern float menu_effects_data_27e4d0[9];
extern uint8 menu_effects_data_27e4f4;
extern uint8 menu_effects_data_27e500;
extern uint8 menu_effects_data_27e50c;
extern uint8 menu_effects_data_27e518;
extern uint8 menu_effects_data_27e524;
extern uint8 menu_effects_data_27e530;
extern uint8 menu_effects_data_27e53c;
extern uint8 menu_effects_data_27e560;
extern float menu_effects_data_27e640[8];
extern float menu_effects_data_27e660[12];
extern uint8 menu_effects_data_27e6d0;
extern uint8 menu_effects_data_27e6e0;
extern int128 menu_effects_block_27e754;
extern uint8 menu_effects_data_2c4310;
extern uint16 menu_effects_data_2c43a0[8];
extern uint16 menu_effects_data_2c43b0[10];
extern int16 menu_effects_text_2c43c4[4];
extern uint8 menu_effects_data_2c5610[48];
extern uint16 menu_effects_data_2c5640[16];
extern int frame_time_microseconds;  // length of the last frame in microseconds
extern int particle_effect_count;  // effect setting from 2 to 10
extern int menu_effects_int_2cb600;
extern int menu_effects_int_2cb604;
extern int applied_effect_scale_tenths;  // effect scale in use, in tenths
extern int time_effect_duration_choice;  // choice of 0 to 3 setting the effect duration
extern int menu_effects_int_2cb73c;
extern int menu_effects_int_2cb740;
extern int menu_effects_int_2cb7f8;
extern int menu_effects_int_2cb7fc;
extern int menu_effects_int_2cb800;
extern int menu_effects_int_2cb804;
extern int menu_effects_int_2cba48;
extern int int_2cba50;
extern int menu_frame_counter;  // frame number counted by the main tick
extern int64 long_2d0000;
extern int int_2d000c;
extern int64 portal_render_callback;  // function run by the portal draw hook
extern int int_2d0e30;
extern uint8 menu_effects_data_2e36d0;
extern int selected_chaos_effect;  // effect value picked from a menu option
extern int64 tornado_effect_state;  // pointer to effect state used by tornado and faces
extern int64 long_2f4838;
extern int64 long_2f4840;
extern int64 long_2f4848;
extern int64 long_2f4850;
extern int particle_effect_mode;  // option value 1 to 4 for spawned particles
extern int int_2f4b60;
extern int is_particle_switch_one_on;  // particle option switch read by effect update
extern int particle_color_mode;  // option value, 8 selects a special colour
extern int is_particle_option_attached;  // switch compared with particle state
extern int is_weapon_particle_effect_on;  // particle switch read by weapon effects
extern int is_particle_switch_two_on;  // second particle option switch
extern int int_2f4b78;
extern int is_particle_switch_three_on;  // third particle option switch
extern int is_particle_switch_four_on;  // fourth particle option switch
extern int is_particle_switch_five_on;  // fifth particle option switch
extern int int_2f4b88;
extern int effect_target_mode;  // chosen target of effects, 1 or 2 special
extern int portal_effect_line_style;  // line style mode of the glow lines
extern int portal_effect_animation_phase;  // float phase of the portal drawing
extern int64 is_glow_line_override_on;  // nonzero changes glow line drawing
extern int int_2f5138;
extern int particle_color_choice;  // colour option of spawned particle effects
extern int menu_effects_int_2f52d4;
extern int particle_retry_count;  // countdown of three for effect start
extern int particle_last_started_at;  // clock value pacing effect starts
extern int64 menu_effects_long_2f52e0;
extern int body_effect_bone_count;  // effects started on body bones, used as delay
extern int64 rewind_effect_job_data;  // pointer to effect job block
extern int rewind_effect_job_state;  // state 1 or 2 of the effect job
extern int aligned_allocation_offset;  // offset advanced in 8-byte steps
extern int64 spawn_particle_data;  // pointer to particle data used when drawing
extern int int_2f5b78;
extern int int_2f5b7c;
extern int sky_exposure_bits;  // exposure result applied to drawn effects
extern uint8 menu_effects_data_2f5b84;
extern int menu_effects_int_2f5bbc;
extern int menu_effects_int_2f5bd4;
extern uint8 effect_entity_slots[184];  // 24-byte slots of effect entities
extern int menu_effects_int_2f5d9c;
extern int64 long_2f6040;
extern int menu_effects_int_2f6048;
extern int menu_effects_int_2f604c;
extern int64 overlay_effect_texture;  // released when the overlay effect is off
extern int64 menu_effects_long_2f6058;
extern int menu_effects_int_2f6060;
extern int menu_effects_int_2f6064;
extern int overlay_vertex_count;  // count limited to 256 in overlay geometry
extern int menu_effects_int_2f606c;
extern int menu_effects_int_2f6070;
extern int overlay_color_mode;  // colour option, 6 and 7 special
extern int64 menu_effects_long_30ddd0;
extern int64 menu_effects_long_30ddd8;
extern int menu_effects_int_30dde0;
extern int64 menu_effects_long_30ddf0;
extern int menu_effects_int_30ddf8;
extern int64 menu_effects_long_30de00;
extern int grid_visible_item_bits;  // bit per picture grid item drawn
extern int menu_effects_int_30de18;
extern int64 backdrop_shown_page_key;  // page and tab pair of the drawn backdrop
extern int backdrop_stable_frame_count;  // count used by row fading
extern int menu_effects_int_30de28;
extern char is_row_fade_active;  // row fade switch used by list drawing
extern int menu_effects_int_30de30;
extern int64 menu_effects_long_30de38;
extern int64 menu_effects_long_30de40;
extern int64 menu_effects_long_30de48;
extern int64 row_fade_progress;  // double progress of the row fade
extern int backdrop_last_frame_stamp;  // stamp for elapsed frame time
extern int64 menu_effects_long_30de78;
extern int menu_effects_int_30de80;
extern int menu_effects_int_30de84;
extern int64 menu_effects_long_30de88;
extern int64 menu_effects_long_30de90;
extern int menu_effects_int_30de9c;
extern int menu_effects_int_30dea0;
extern uint32 * menu_effects_data_30dea8;
extern int grid_item_count;  // item count of the picture grid
extern uint8 grid_item_records;  // 40-byte records of picture grid items
extern char menu_effects_byte_30e218;
extern char menu_effects_byte_30e21c;
extern int menu_effects_int_30e220;
extern char menu_effects_byte_30e224;
extern int menu_effects_int_30e228;
extern int menu_effects_int_30e22c;
extern int menu_effects_int_30e230;
extern int menu_effects_int_30e234;
extern int menu_effects_int_30e238;
extern int64 list_scroll_speed;  // double scroll speed used by backdrop
extern int int_30e250;
extern char menu_effects_byte_30e640;

// ---- Menu Header ----
extern char ** pointer_23cfe0;
extern char ** pointer_23d2d0;
extern uint8 * pointer_23d310;
extern char ** pointer_23d950;
extern uint64 data_23e820[96];
extern double menu_header_data_240c10[2];
extern double menu_header_data_240df0[2];
extern uint8 menu_header_data_240ec0;
extern double menu_header_data_241030[2];
extern int128 menu_header_block_241490;
extern int128 menu_header_block_241770;
extern uint8 menu_header_data_2418b0;
extern double menu_header_data_241950[2];
extern uint8 menu_header_data_2419e0;
extern int128 menu_header_block_241b00;
extern double menu_header_data_241c00[2];
extern int128 menu_header_block_241d80;
extern int128 menu_header_block_241e70;
extern double menu_header_data_241fc0[2];
extern double data_242090[2];
extern int128 menu_header_block_2424a0;
extern uint8 menu_header_data_2424b0;
extern double menu_header_data_242520[2];
extern int16 menu_header_short_244924;
extern int16 menu_header_short_244926;
extern int16 menu_header_short_244928;
extern Vec256 menu_header_block_2449c0;
extern Vec256 menu_header_block_244bc0;
extern Vec256 block_244de0;
extern Vec256 block_244f40;
extern Vec256 block_245340;
extern Vec256 menu_header_block_245400;
extern Vec256 block_245500;
extern Vec256 block_245560;
extern char * aArtDecoHeavy;
extern char * aEditEntity;
extern char * aSerendipity;
extern char * aArtDecoCurrenc;
extern char * aSettingsMenu;
extern char * aRadioMenu;
extern char * aMainMenu;
extern char * aWardrobeMenu;
extern char * aTvMenu;
extern char * aLayout;
extern char * a100List;
extern char * aFont_0;
extern char * aPaint;
extern char * aAttachment;
extern char * aManualPlacemen;
extern char * aGtaSubtract;
extern char * aEmbedfonts;
extern char * aTheirReadyOutf;
extern char * aReadyOutfits;
extern char * aGameReadyOutfi;
extern char * aOutfitPresets;
extern char * aPresets;
extern char * aAllHiddenMapSe;
extern char * aHiddenMapSets;
extern char * aAllObjects;
extern char * aObjects;
extern char aStormcontracts[15];
extern char * aColors;
extern char * aAllVideos;
extern char * aHiddenWeapons;
extern char * aStations;
extern char * aPairedAnimatio;
extern char * aAnimations;
extern char * aAllChannels;
extern char * aM3uChannels;
extern char * aPedsAnimals;
extern char * aSongs;
extern char * aStyles;
extern char * aSemjaseS;
extern char aVisibleColour[15];
extern char * aWeaponEditor;
extern char * aStormChaser;
extern char * aRobinProRegula;
extern char * aArtDecoRegular;
extern char * aMachinePro;
extern char * aArtDecoMono;
extern char * aPricedown;
extern char * aExpulsion;
extern char * aCopyFrom;
extern char * aFinish;
extern char * aPalette;
extern char * aManageEntityDa;
extern char * aFooterPicture;
extern char * aHeaderPicture;
extern char * aTheme_0;
extern char * aArtDecoGamerBo;
extern char * aRobinProBold;
extern char * aArtDecoMonoBol;
extern char * aArtDecoBold;
extern char * aArtDecoCondens;
extern char aLoadOnTheSpoon[24];
extern char * aPricedownItali;
extern char * aRageItalic;
extern char * aVelora;
extern char * aLugia;
extern char * aConsoleTrainer;
extern char * aGui;
extern char * aArtDecoRegular_1;
extern char * aArtDecoRegular_0;
extern char * aArtDecoBoldIi;
extern char aMf[3];
extern char * aLeonida;
extern char * aILeonidaI;
extern char * aCustomVideosEx;
extern char * aGameFont;
extern uint8 data_27c1a0[1696];
extern uint8 data_27f670[1728];
extern uint16 data_27fd30[56];
extern uint16 data_27fda0[32];
extern uint32 data_280850[11];
extern uint16 data_280940[32];
extern char * aTitleFont;
extern uint8 menu_header_data_281fa0;
extern uint8 menu_header_data_2c0310;
extern uint8 menu_header_data_2c55a0;
extern uint8 menu_header_data_2c55c0;
extern float menu_header_data_2c55e0[10];
extern uint8 menu_header_data_2c5608[8];
extern uint8 menu_header_data_2c56b0[48];
extern double menu_header_data_2c56e0[10];
extern char menu_header_data_2c5730[288];
extern uint8 menu_header_data_2c5850;
extern uint8 menu_header_data_2c5890;
extern uint8 menu_header_data_2c58b0;
extern uint8 menu_header_data_2c58f0;
extern uint8 menu_header_data_2c5910;
extern uint8 menu_header_data_2c5920;
extern uint8 menu_header_data_2c5970;
extern uint8 menu_header_data_2c59b0;
extern uint8 menu_header_data_2c59e0;
extern uint8 menu_header_data_2c5a00;
extern uint8 menu_header_data_2c5a50;
extern uint8 menu_header_data_2c5a70;
extern uint8 menu_header_data_2c5a90;
extern uint8 menu_header_data_2c5ae0;
extern uint8 menu_header_data_2c5b00;
extern char has_custom_page_title;  // whether the page title is taken from a special buffer
extern uint8 data_2c9c80;
extern int64 menu_top_position;  // y position of the menu top in layout units
extern int64 menu_header_long_2d17a0;
extern int weapon_editor_player_choice;  // chosen player for weapon editor, zero for self
extern int64 collectibles_data;  // pointer to collectible category data
extern int collectibles_category_index;  // selected category, 99 treated specially
extern int open_submenu_kind;  // menu group id below 9 read by camera and title
extern int header_picture_index;  // current theme header picture plus one
extern int64 picture_loader_shared;  // pointer to shared picture loader block
extern int header_picture_override;  // nonzero value overriding the header picture
extern int first_person_group_id;  // group id set when a page opens
extern int open_vehicle_class;  // vehicle class of the open page
extern int open_costume_category;  // costume category of the open page
extern int title_page_variant;  // low bit chooses the page variant
extern int open_theme_part_index;  // entry index of the open theme page
extern uint8 menu_header_data_2f6ad0;
extern int128 menu_header_block_2f6b20;
extern int64 menu_header_long_2f6b30;
extern char menu_header_byte_2f6b38;
extern uint8 page_title_buffer;  // text buffer for composed page title
extern uint8 menu_header_data_2f6b64;
extern uint8 menu_header_data_2f6b68;
extern uint8 * menu_header_data_2f6b70;
extern uint8 menu_header_data_2f6ba0;
extern uint8 title_suffix_buffer;  // text buffer for title with suffix
extern uint8 menu_header_data_2f6c48;
extern int64 long_2fe5d8;
extern int int_30d580;
extern int int_30e840;
extern int header_bitmap_height;  // value rounded when painting header bitmaps
extern char is_header_frame_drawn;  // set by header drawing, cleared per frame
extern int64 long_31c4e8;
extern int64 menu_header_long_31c8a0;
extern int128 menu_header_long_31c8a8;
extern int menu_header_int_31c8b8;
extern int menu_header_int_31c8bc;
extern int menu_header_int_31c8c0;
extern int menu_header_int_31c8c4;
extern int menu_header_int_31c8c8;
extern int menu_header_int_31c8cc;
extern int64 tab_strip_offset;  // double offset used by tab strip drawing
extern int64 menu_chrome_height;  // double value blended into header drawing

// ---- Menu Navigation ----
extern uint8 loc_4;
extern uint32 data_224d80[40];
extern uint8 menu_navigation_data_225d51;
extern uint8 * pointer_23e020;
extern uint32 data_2443c8[2];
extern Vec256 menu_navigation_block_244cc0;
extern char * aNoRowInTheMenu;
extern char * aNoRowOnThisPag;
extern char * aSetPDSDS;
extern char * aColourPickerDS;
extern char * aMenuOpen;
extern char * aAll6AnimationH_0;
extern char * aAll6CustomHotk_0;
extern char * aAll6AnimationH;
extern char * aAll6CustomHotk;
extern char * aTheMenuCannotB;
extern char * aLeonidaIsStill;
extern char * aMenuClose;
extern char * aNotInAVehicle;
extern char * aHotkeyRemoved;
extern char * aPageDSAD;
extern char * aSearchPDSDHits;
extern char * aOpenPhotoStudi_0;
extern char * text_25fec2;
extern char * aFlyingCarR1UpR;
extern char * aSS;
extern char aFontFaceFont14_0[21];
extern char * aHotkey_0;
extern char * aLeonidaNoRowIn;
extern char * aLeonidaNoRowOn;
extern char * menu_navigation_text_2656f6;
extern uint16 data_27d71c[5];
extern char * aHeader_0;
extern int16 menu_navigation_data_2c4018[12];
extern int int_2c9a6c;
extern int menu_page_key_cache_id[];  // id the page entry name cache is built for
extern int64 long_2c9a88;
extern int128 block_2c9a90;
extern int menu_page_scroll_offset;  // row offset reset when a page is opened
extern int animation_list_category;  // category of the open animation list
extern int menu_back_stack_depth;  // number of remembered pages to go back through
extern int128 selected_animation_state;  // animation entry picked and its group
extern int64 animation_play_state;  // state of the chosen animation, 2 while playing
extern int menu_navigation_int_2ca200;
extern int last_option_press_frame;  // frame noted when an option was activated
extern Vec256 menu_navigation_data_2cabf0;
extern int int_2cae64;
extern int selected_livery_slot;  // livery slot open in the paint page, -1 for none
extern int int_2cb200;
extern int int_2cb86c;
extern int menu_navigation_int_2cb898;
extern int sorted_list_source_id;  // which list is being sorted
extern int int_2cb930;
extern int note_page_selection;  // choice 0 to 4 on a page, changed with a button
extern int menu_navigation_int_2cb9a8;
extern int menu_navigation_int_2cb9ac;
extern int menu_navigation_int_2cb9b0;
extern int pending_page_row;  // row to select after opening a page, -1 for none
extern int menu_navigation_int_2cb9c0;
extern int integrity_failure_code;  // code of a failed integrity check, 0 if fine
extern int game_native_call_count;  // counter raised before many calls in menu functions
extern int int_2cebb4;
extern int64 long_2cebb8;
extern int64 menu_navigation_long_2d16e8;
extern int selected_menu_row;  // row highlighted in the menu
extern int64 favorite_vehicle_list;  // saved favorite vehicles, 32 bytes each
extern int menu_tab_depth;  // level number of the menu tab or back stack
extern Vec256 held_key_codes;  // block of codes checked for held keys and rows
extern int64 model_entry_table;  // table of model entries, 8 bytes each
extern uint128 * menu_navigation_data_2e1010;
extern uint32 menu_navigation_data_2e1140[1];
extern int64 menu_navigation_long_2e14c8;
extern int wardrobe_rebuild_flags;  // bits asking to rebuild the wardrobe list
extern uint32 menu_navigation_data_2e1b70[8];
extern int spawn_file_entry_state;  // count or state of the loaded spawn file list
extern int128 spawn_file_name;  // name data of the spawn file being loaded
extern int have_assets_finished;  // set when finished asset requests were released
extern int pending_menu_row_action;  // one based row picked, 0 for none
extern int nearby_ped_count;  // number of nearby peds listed
extern int64 nearby_ped_list;  // listed nearby peds, 24 bytes each
extern int chosen_ped_voice_index;  // number picked for a ped option
extern int chosen_ped_style_index;  // second number picked for a ped option
extern uint8 saved_place_slots;  // six saved places with labels
extern uint8 menu_navigation_data_2e2e78;
extern int int_2e35e0;
extern int int_2e39fc;
extern int day_length_setting;  // day length value limited against the game
extern int menu_open_first_button;  // first configured button of the menu shortcut
extern int menu_open_second_button;  // second configured button of the menu shortcut
extern int is_colour_picker_open;  // state used while editing a color
extern int64 current_page_row_table;  // pointer to 16-byte rows of the open page
extern int int_2ed714;
extern int menu_navigation_int_2ed868;
extern int is_portal_view_blocking;  // nonzero blocks several input and camera features
extern int is_pad_modifier_bit_on;  // bit 24 of pad state, not bindable row
extern int int_2eee28;
extern int open_menu_page_id;  // id of the menu page being shown
extern int menu_page_open_direction;  // 1 or 2 set when a page opens
extern int livery_sticker_split_count;  // count used to split liveries from stickers
extern int menu_scroll_top_row;  // first visible row, window of six
extern int int_2eff6c;
extern int int_2f2404;
extern int spooner_action_cooldown;  // countdown set to 14 that blocks file loading
extern int int_2f34f4;
extern int int_2f34f8;
extern int colour_picker_owner;  // 1 vehicle paint, 2 timecycle, 0 none
extern int int_2f3500;
extern int int_2f3504;
extern int int_2f3508;
extern int int_2f3510;
extern int menu_navigation_int_2f3514;
extern int64 long_2f3518;
extern int int_2f3520;
extern int int_2f3524;
extern int colour_picker_held_buttons;  // buttons latched while picker is open
extern int int_2f352c;
extern int menu_navigation_int_2f3530;
extern int64 long_2f3534;
extern int menu_navigation_int_2f353c;
extern int menu_stick_raw_value;  // stick byte run through a deadzone
extern int int_2f3544;
extern int64 menu_navigation_long_2f3548;
extern Vec256 block_2f3570;
extern int int_2f3590;
extern uint8 data_2f35d8;
extern char typed_name_text;  // name shown in a quoted notification
extern int int_2f37f4;
extern int int_2f37f8;
extern int int_2f3800;
extern int menu_navigation_int_2f3804;
extern int menu_cursor_row;  // row value compared with page position
extern int menu_navigation_int_2f380c;
extern int menu_page_row_count;  // row count of the current page
extern int menu_navigation_int_2f3814;
extern int menu_navigation_int_2f3818;
extern int menu_row_action_at;  // clock value used for elapsed time
extern int bound_button_choice_one;  // chosen button index of a key binding
extern int bound_button_choice_two;  // second button index of a key binding
extern int vehicle_feature_hotkey_mode;  // bindable vehicle feature setting
extern int menu_navigation_int_2f646c;
extern int vehicle_hotkey_feature_mode;  // bindable vehicle paint or flight setting
extern int64 menu_search_data;  // pointer to search results block
extern Vec256 menu_tab_page_stack;  // page ids remembered per tab level
extern uint32 favourite_slot_targets[5];  // targets stored in favourite slots
extern int int_2f68c8;
extern int settings_counter_value;  // number shown in settings, limited values
extern uint8 * data_2f6a60;
extern uint8 menu_navigation_data_2f6aa0;
extern int is_theme_editing_ready;  // gate checked before editing a theme option
extern int page_row_marked_bits;  // bit per row of the current page
extern int stick_sample_toggle;  // value flipped each menu frame
extern int int_2fffd0;
extern int int_2fffd8;
extern int int_300028;
extern int int_30002c;
extern int menu_shoulder_button_bits;  // two button bits kept for menu navigation
extern int is_menu_open_blocked;  // value checked before menu handling
extern int menu_navigation_int_3030d0;
extern int menu_navigation_int_3030d4;
extern int menu_navigation_int_3030d8;
extern int menu_navigation_int_3030dc;
extern int menu_navigation_int_3030e0;
extern int64 menu_navigation_long_3030e8;
extern Vec256 menu_navigation_block_3030f0;
extern Vec256 menu_frame_settings_copy;  // copy of the menu settings block for a frame
extern int menu_navigation_int_303130;
extern int menu_navigation_int_303134;
extern int menu_navigation_int_303138;
extern int menu_navigation_int_30313c;
extern int menu_repeat_last_at;  // clock value for a two tick menu delay
extern Vec256 menu_page_history;  // page ids pushed when entering pages
extern int int_303170;  // incremented each menu frame
extern int menu_navigation_int_303174;
extern int menu_navigation_int_303178;
extern int menu_hold_repeat_value;  // value used to check hold to repeat
extern int menu_navigation_int_303180;
extern uint32 menu_navigation_data_303184;
extern int menu_navigation_int_303188;
extern int menu_scroll_repeat_phase;  // phase of repeat timing used for scrolling
extern int menu_navigation_direction;  // direction value of the last menu step
extern int64 edited_option_value_pointer;  // pointer to the value of the changed option
extern char * data_3031a0;
extern int64 edited_option_callback;  // pointer saved when an option value changes
extern int64 menu_navigation_long_3031d8;
extern int menu_navigation_int_3031e0;
extern int menu_navigation_int_3031e4;
extern int menu_opened_row;  // row saved when a page opens at a row
extern int menu_navigation_int_3031ec;
extern int menu_navigation_int_30321c;
extern int menu_navigation_int_303220;
extern int menu_navigation_int_303224;
extern int menu_navigation_int_303228;
extern int menu_navigation_int_30322c;
extern int menu_shown_row_limit;  // row number compared with the selection
extern int64 long_303238;
extern uint8 menu_navigation_data_303300;
extern uint8 menu_navigation_data_30335a;
extern uint8 menu_navigation_data_30335c;
extern uint8 menu_navigation_data_30339e;
extern uint8 menu_navigation_data_3033a0;
extern uint8 menu_navigation_data_3033fa;
extern uint8 menu_navigation_data_3033fc;
extern uint8 menu_navigation_data_30343e;
extern int menu_navigation_int_303440;
extern int menu_navigation_int_303444;
extern int menu_navigation_int_303448;
extern int menu_message_text;  // text for messages with button icons
extern int menu_navigation_int_303554;
extern int menu_navigation_int_303558;
extern int int_30355c;
extern int64 long_303560;

// ---- Menu Options ----
extern char * pointer_224fc0;
extern int128 menu_options_block_2253b0;
extern uint8 menu_options_data_225430;
extern char menu_options_data_240654[4];
extern int128 menu_options_block_241050;
extern int128 menu_options_block_2415e0;
extern int128 menu_options_block_242410;
extern int128 menu_options_block_242420;
extern uint32 menu_options_data_242690[2];
extern float menu_options_data_242fa0[2];
extern uint8 menu_options_data_242fa8;
extern float menu_options_data_243218[2];
extern uint32 menu_options_data_243798[2];
extern float menu_options_data_243d88[2];
extern float menu_options_data_2445f0[2];
extern Vec256 menu_options_block_244a40;
extern uint64 menu_options_data_244e00[4];
extern Vec256 menu_options_block_244e20;
extern Vec256 menu_options_block_244ec0;
extern Vec256 menu_options_block_245380;
extern char * aNoPlayerInvent;
extern char * aCarsBikesAndBo;
extern char * aPs5ProOnly;
extern char * aGetOutOfItFirs;
extern char * aSpawnAPetFirst;
extern char * aRestoreLoadout_1;
extern char * aRestoreLoadout_0;
extern char * aAimAtAPedFirst;
extern char * aSaveLoadoutNoW;
extern char * aAutoDriveOnHan;
extern char * aModelSwapDoesI;
extern char * aMissionCarVehi;
extern char * aSomeoneIsDrivi;
extern char * aTheListIsNotLo;
extern char * aThisPlaceSData;
extern char * aOnlyFromTheDri;
extern char * aNoOtherSeat;
extern char * aNoFreeSeat;
extern char * aSitInAVehicleW;
extern char * aUpdateLeonidal_0;
extern char * aSetPDSS;
extern char * aThePropDidNotS;
extern char * aSpawnQueueFull;
extern char * aLastCarIsTooFa;
extern char * aPleaseWaitForT;
extern char * aStillReadingTh;
extern char * aChauffeurStuck;
extern char * aTheObjectDidNo;
extern char * aNoPlayerPositi;
extern char * aPlayInStoryMod;
extern char * aNoCharacterCha;
extern char * aBusyTryAgain_0;
extern char * aAutoDriveTheGa;
extern char * aVehicleMenuDel;
extern char * aTennisAddsARac;
extern char * aChauffeurWaypo;
extern char * aNoAnimalWithin;
extern char * aComeToMeNoDriv;
extern char * aNoOutfitForThe;
extern char * aTheLastThrowIs;
extern char * aAnimationsSetP;
extern char * aReturnToYourBo;
extern char * aAnExportIsAlre;
extern char * aNoMissionIsRun;
extern char * aSaveLoadoutRes;
extern char * aRestoreLoadout;
extern char * aAMapIsStillUnl;
extern char * aSpawnsStillLoa;
extern char * aACloneIsStillL;
extern char * aPsychokinesisI;
extern char * aRagdollOnFootW;
extern char * aDisguiseHidMeT;
extern char aNoBodyOff[14];
extern char * aAlreadyAtTheLo;
extern char * aAlreadyAtTheHi;
extern char * aYouAlreadyHave_0;
extern char * aTheFileListIsO;
extern char * aComeToMeTheCar;
extern char * aCannotCloneThi;
extern char aTaaNeedsAnUnlo[27];
extern char * aGetInAVehicle;
extern char aPossessReqDPed[39];
extern char * aTheGameRefused_4;
extern char * aComeToMeTheDri_0;
extern char * aTheCurrentLook;
extern char * aComeToMeCancel;
extern char * aThisCopyOfLeon_0;
extern char * aMissionCarNotT;
extern char * aComeToMeTheDri;
extern char * aActPDSADVD;
extern char * aChauffeurStuck_0;
extern char * aBusyWithAnothe;
extern char * aNoPlayer_0;
extern char aOn[4];
extern char * aNoControl;
extern char * aSwitching;
extern char * aLoading_0;
extern char * aPaused_0;
extern char * aScreenFaded;
extern char * aPlayerDead;
extern char * aPressReplayAga;
extern char * aNoCarWithin20M;
extern uint32 data_270560[512];
extern uint8 menu_options_data_27d2d0;
extern uint64 menu_options_data_27d360[4];
extern uint64 menu_options_data_27d670[16];
extern uint8 menu_options_data_27d704[6];
extern float menu_options_data_27d800[8];
extern uint8 menu_options_data_27dba0;
extern uint32 menu_options_data_27dbd0[204];
extern char menu_options_data_27e3b0[51];
extern uint8 menu_options_data_27e3ed[12];
extern uint16 menu_options_data_27e3f9[7];
extern uint32 data_281620[68];
extern uint8 data_2bf210;
extern uint8 data_2bf240;
extern uint32 data_2c1720[24];
extern uint8 menu_options_data_2c4050;
extern uint8 menu_options_data_2c406c;
extern uint8 menu_options_data_2c4080;
extern Vec256 block_2ca270;
extern Vec256 block_2ca290;
extern int int_2cabc8;
extern int menu_options_int_2cac10;
extern int menu_options_int_2cae8c;
extern int menu_options_int_2cae90;
extern int player_size_percent;  // size setting of the player, 100 to 3000
extern int64 portal_saved_direction;  // two floats used when placing a portal
extern char menu_options_byte_2cb5db;
extern int menu_options_int_2cb5dc;
extern int menu_options_int_2cb5ec;
extern int menu_options_int_2cb5f0;
extern int menu_options_int_2cb704;
extern int int_2cb814;
extern uint8 menu_options_data_2cb840;
extern int int_2cea64;
extern int int_2ceafc;
extern int display_option_first_setting;  // display option that counts as on when 1
extern int display_option_second_setting;  // display option that counts as on when 2
extern uint8 menu_options_data_2ceb18;
extern int is_video_flag_bit20_enabled;  // switch taken from bit 20 of a packed setting
extern int64 local_player_slot_table;  // data pointer holding the player ped values
extern int64 menu_options_long_2d16d8;
extern int queued_menu_command;  // menu command waiting to run
extern int int_2d8fb8;
extern int chaos_option_request;  // chaos option picked in the menu
extern int picked_option_value;  // value byte of the activated menu option
extern int int_2e0e18;
extern int int_2e0ecc;
extern int int_2e0ed0;
extern int int_2e0ed4;
extern int int_2e0ed8;
extern int128 block_2e0ee0;
extern int menu_options_int_2e0ef0;
extern int64 menu_options_long_2e0ef4;
extern int menu_options_int_2e0efc;
extern int random_outfit_first_option;  // switch of the model changer
extern int random_outfit_second_option;  // second switch of the model changer
extern uint16 menu_options_data_2e1b90[256];
extern int64 long_2e1db8;
extern int int_2e23d8;
extern uint8 catalog_entry_name_buffer[340];  // buffer for a catalog entry name
extern int menu_options_int_2e2864;
extern int is_outfit_protection_enabled;  // option read in the main tick
extern int weapon_effect_toggles[];  // weapon effect switch values
extern int int_2ebc6c;
extern int int_2ebc84;
extern int int_2ebde0;
extern int int_2ebe70;
extern int chaos_weapon_choice;  // weapon or effect chosen for chaos peds
extern int64 long_2ecab0;
extern int int_2ecab8;
extern int int_2ecd74;
extern int int_2ecd90;
extern int int_2ece38;
extern int int_2ececc;
extern int int_2ed2e0;
extern int int_2ed2e4;
extern int int_2edb64;
extern int int_2edd74;
extern int int_2eddc0;
extern int int_2ede38;
extern int64 active_toggle_bits;  // bit set of switches that are on
extern int int_2ede48;
extern int int_2edee8;
extern int int_2edeec;
extern int int_2ee278;
extern int int_2ee614;
extern int int_2ee6cc;
extern int128 possess_target_ped;  // ped handle chosen for possession
extern int128 possess_original_ped;  // ped handle saved when possessing
extern int int_2eeddc;
extern int pee_action_request;  // set by menu option to start peeing
extern int option_change_revision;  // counter bumped by many option updates
extern int int_2efd98;
extern int int_2effa0;
extern int vehicle_menu_option_value;  // value picked from a vehicle menu option
extern int int_2effec;
extern int vehicle_menu_offset_choice;  // menu value minus 30, so signed around zero
extern int int_2efff4;
extern int vehicle_drive_option_choice;  // value set by a vehicle menu option
extern int vehicle_menu_entry_argument;  // argument of the chosen vehicle menu option
extern int int_2f177c;
extern int int_2f1780;
extern int int_2f1798;
extern int int_2f1e78;
extern int idle_scenario_state;  // stage of the idle scenario animation
extern int idle_scenario_frame_count;  // frame counter of the idle scenario
extern int128 scenario_ped;  // ped handle the scenario was started on
extern int64 scenario_start_position;  // position compared to detect movement
extern int menu_options_int_2f1ec8;
extern int menu_options_int_2f1ecc;
extern int int_2f1ed0;
extern int menu_options_int_2f1ed4;
extern int scenario_still_frame_count;  // frames counted up to 30
extern int128 scenario_last_checked_ped;  // ped handle compared before reapplying
extern int int_2f2408;
extern int int_2f2f70;
extern int int_2f3b08;
extern int int_2f4834;
extern int menu_options_int_2f4858;
extern int int_2f4860;
extern int ped_limit_option_count;  // option value applied to ped limit
extern int ped_option_applied_value;  // ped option value compared to reapply it
extern int is_ped_option_applied;  // set once applied to the last ped
extern int menu_options_int_2f4940;
extern int int_2f4944;
extern int is_time_rewind_blocked;  // ped option that blocks time rewind
extern int menu_options_int_2f4950;
extern int int_2f4954;
extern int menu_options_int_2f4958;
extern int menu_options_int_2f495c;
extern int menu_options_int_2f4960;
extern int menu_options_int_2f4964;
extern int menu_options_int_2f4968;
extern int menu_options_int_2f496c;
extern int is_ped_animation_speed_enabled;  // value 1 turns on the ped animation speed flag
extern int menu_options_int_2f4974;
extern int menu_options_int_2f4978;
extern int menu_options_int_2f497c;
extern int menu_options_int_2f4998;
extern int menu_options_int_2f49a0;
extern int menu_options_int_2f49a4;
extern uint8 menu_options_data_2f4a08;
extern int128 scenario_restore_ped;  // ped handle restored after ending a scenario
extern uint8 menu_slot_active_values;  // per slot values cleared and tested by menu
extern int menu_options_int_2f4a64;
extern int menu_options_int_2f4a74;
extern int menu_options_int_2f4a88;
extern int menu_options_int_2f4aa0;
extern int menu_options_int_2f4aa4;
extern int menu_options_int_2f4aa8;
extern int menu_options_int_2f4aac;
extern int menu_options_int_2f4ab0;
extern int menu_options_int_2f4ab4;
extern int menu_options_int_2f4ab8;
extern int menu_options_int_2f4abc;
extern int vehicle_part_flag_value;  // option value used when setting a part flag
extern int menu_options_int_2f4ac8;
extern int64 menu_options_long_2f4acc;
extern int menu_options_int_2f4ad4;
extern int128 menu_options_block_2f4ad8;
extern int64 menu_options_long_2f4aec;
extern int menu_action_repeat_at;  // clock value pacing a menu action
extern int64 menu_options_long_2f4b18;
extern int menu_options_int_2f4b28;
extern int64 weapon_shared_state;  // pointer to shared weapon effect data
extern int gun_object_slot_cursor;  // copy of object slot index for gun effects
extern int menu_options_int_2f4b98;
extern int64 menu_options_long_2f4ba0;
extern int64 menu_reference_position;  // position that a later point is compared with
extern int gun_effect_wait_count;  // attempt counter of the gun effect
extern int menu_options_int_2f4be4;
extern int int_2f4be8;
extern int menu_options_int_2f4bec;
extern char menu_options_byte_2f4bf8;
extern int menu_options_int_2f4bfc;
extern int menu_options_int_2f4c00;
extern int menu_options_int_2f4c04;
extern int menu_options_int_2f4c08;
extern int menu_options_int_2f4c0c;
extern uint8 menu_options_data_2f4c10;
extern int menu_options_int_2f4c20;
extern char menu_options_byte_2f4c24;
extern uint8 menu_options_data_2f4c30;
extern uint8 menu_options_data_2f4c6f;
extern int menu_options_int_2f4c90;
extern int menu_options_int_2f4c94;
extern int menu_options_int_2f4c98;
extern int menu_options_int_2f4c9c;
extern int menu_options_int_2f4ca0;
extern int menu_option_started_at;  // clock value stamp of a menu option
extern int ped_task_started_at;  // clock value of the last task to aimed point
extern char is_ped_sent_to_point;  // set when a ped is tasked to the aimed point
extern char ped_task_result_flag;  // byte set by menu, cleared when ped is tasked
extern char menu_options_byte_2f4cb2;
extern char byte_2f4cb3;
extern int128 menu_cleared_entity;  // entity handle cleared and checked by menu
extern char menu_options_byte_2f4cd0;
extern int128 menu_last_ped;  // ped handle a menu option was last applied to
extern int128 menu_previous_ped;  // second ped handle kept for the option
extern int menu_options_int_2f4d00;
extern uint8 menu_options_data_2f4d08;
extern uint8 menu_options_data_2f4d20;
extern uint8 menu_options_data_2f4d38;
extern uint8 menu_options_data_2f4d50;
extern uint8 menu_options_data_2f4d68;
extern uint8 menu_options_data_2f4d80;
extern int menu_options_int_2f4d98;
extern int menu_options_int_2f4da0;
extern int128 protected_guard_ped;  // ped handle compared with the selected ped
extern int menu_options_int_2f4db8[];
extern int menu_options_int_2f4dbc;
extern char menu_options_byte_2f4ddc;
extern int menu_options_int_2f4de0;
extern int64 menu_options_long_2f4de8;
extern int menu_options_int_2f4df0;
extern int menu_options_int_2f4df4;
extern int menu_options_int_2f4df8;
extern int menu_options_int_2f4dfc;
extern int menu_options_int_2f4e00;
extern int menu_chosen_index;  // index kept by menu, negative means none
extern int menu_options_int_2f4e08;
extern char menu_options_byte_2f4e0c;
extern int menu_options_int_2f4e10;
extern int menu_options_int_2f4e14;
extern int128 menu_options_block_2f4e34;
extern int menu_options_int_2f4e4c;
extern int128 menu_options_block_2f4e50;
extern int128 menu_saved_position_one;  // vector saved by a menu action
extern int128 menu_saved_position_two;  // second vector saved and subtracted from
extern int spawn_offset_value_a;  // value copied to all parts of a vector in menu
extern int128 menu_spawned_entity;  // entity handle checked by menu action
extern int menu_options_int_2f4e98;
extern int64 menu_entity_table_one;  // pointer to per slot handle pairs
extern int64 menu_entity_table_two;  // pointer to second per slot handle pairs
extern int128 menu_options_long_2f4eb0;
extern uint8 menu_options_data_2f4ec0;
extern uint8 * menu_hint_text;  // text with button names turned into icons
extern uint8 menu_hint_entry_table;  // 24-byte entries with an active byte
extern uint8 menu_options_data_2f4fd4;
extern int64 menu_options_long_2f5080;
extern int menu_distance_value;  // value clamped to not below zero
extern int menu_options_int_2f509c;
extern int menu_options_int_2f50b0;
extern int menu_options_int_2f50b4;
extern int menu_options_int_2f50c0;
extern int menu_options_int_2f50d0;
extern int menu_options_int_2f50e8;
extern Vec256 menu_options_block_2f5110;
extern int64 menu_options_long_2f513c;
extern int menu_options_int_2f5144;
extern int open_submenu_index;  // index into 20-byte menu group records
extern int first_person_option_choice;  // option value of first person camera
extern int gun_effect_menu_choice;  // chosen option compared with active gun effect
extern int64 menu_spawn_parameters;  // 176-byte parameter block for a native call
extern int menu_options_int_2f536c;
extern int menu_options_int_2f5370;
extern int menu_options_int_2f5374;
extern int menu_options_int_2f5378;
extern int menu_options_int_2f5380;
extern char menu_options_byte_2f538a;
extern char menu_options_byte_2f5395;
extern int menu_options_int_2f53a4;
extern Vec256 * menu_spawn_result_buffer;  // buffer cleared and filled by the native
extern int menu_spawn_result_value;  // out value of the native call
extern int is_display_bit5_on;  // pad state bit 5 for a display option
extern int is_display_bit7_on;  // pad state bit 7 for a display option
extern int is_display_bit6_on;  // pad state bit 6 for a display option
extern int int_2fff48;
extern int int_2fffd4;
extern int int_2fffdc;
extern int int_303568;

// ---- Menu Pages ----
extern uint8 menu_pages_data_225420;
extern uint8 * pointer_2381d0;
extern char ** menu_pages_pointer_23b4d0;
extern char ** menu_pages_pointer_23b4f0;
extern char ** menu_pages_pointer_23b530;
extern char * pointer_23be60;
extern uint16 data_23bfd0[648];
extern uint8 * menu_pages_pointer_23c840;
extern uint8 * pointer_23c930;
extern char ** menu_pages_pointer_23c990;
extern char ** menu_pages_pointer_23c9b0;
extern char ** menu_pages_pointer_23c9d0;
extern uint128 menu_pages_data_23c9f0[18];
extern uint8 menu_pages_data_23cb10;
extern uint8 * menu_pages_pointer_23cc60;
extern uint8 menu_pages_data_23cc70;
extern char * menu_pages_pointer_23ceb0[2];
extern char ** menu_pages_pointer_23ced0;
extern uint8 menu_pages_data_23cf00;
extern char * menu_pages_pointer_23cfa0[5];
extern char ** menu_pages_pointer_23cfd0;
extern uint8 * menu_pages_pointer_23d040;
extern char ** menu_pages_pointer_23d0b0;
extern char ** menu_pages_pointer_23d0d0;
extern char * menu_pages_pointer_23d0e0;
extern uint8 * menu_pages_pointer_23d110;
extern uint8 menu_pages_pointer_23d140;
extern uint8 menu_pages_pointer_23d170;
extern char ** menu_pages_pointer_23d190;
extern char ** menu_pages_pointer_23d1c0;
extern uint8 menu_pages_data_23d1e0;
extern char * menu_pages_pointer_23d2f0[3];
extern uint8 * menu_pages_pointer_23d340;
extern char ** menu_pages_pointer_23d360;
extern char ** menu_pages_pointer_23d3b0;
extern char * menu_pages_pointer_23d3d0;
extern uint128 menu_pages_data_23d990[48];
extern char * menu_pages_pointer_23dc90[5];
extern uint128 menu_pages_data_23dcc0[27];
extern uint128 menu_pages_data_23de70[27];
extern char ** menu_pages_pointer_23eb20;
extern uint8 * menu_pages_pointer_23eb50;
extern uint8 menu_pages_data_23ebb0;
extern int128 menu_pages_block_240da0;
extern int128 menu_pages_block_240e80;
extern int128 menu_pages_block_240fb0;
extern int128 menu_pages_block_240fc0;
extern int128 menu_pages_block_240fd0;
extern int128 menu_pages_block_2410c0;
extern int128 menu_pages_block_2410d0;
extern int128 menu_pages_block_2410e0;
extern int128 menu_pages_block_2411d0;
extern int128 menu_pages_block_2411e0;
extern uint32 menu_pages_data_241300[4];
extern int128 menu_pages_block_241340;
extern uint32 menu_pages_data_241390[4];
extern int128 menu_pages_block_241430;
extern int128 menu_pages_block_241440;
extern int128 menu_pages_block_241520;
extern int128 menu_pages_block_241530;
extern int128 menu_pages_block_241540;
extern int128 menu_pages_block_241700;
extern int128 menu_pages_block_241710;
extern int128 menu_pages_block_241810;
extern int128 menu_pages_block_241820;
extern int128 menu_pages_block_241830;
extern int128 menu_pages_block_2418f0;
extern int128 menu_pages_block_241900;
extern int128 menu_pages_block_241910;
extern char menu_pages_data_241a60[16];
extern int128 menu_pages_block_241ac0;
extern int128 menu_pages_block_241bb0;
extern int128 menu_pages_block_241d20;
extern int128 menu_pages_block_241d30;
extern int128 menu_pages_block_241e10;
extern int128 menu_pages_block_241e20;
extern int128 menu_pages_block_241e30;
extern int128 menu_pages_block_241e40;
extern int128 menu_pages_block_241f30;
extern int128 menu_pages_block_241f40;
extern int128 menu_pages_block_242100;
extern int128 menu_pages_block_242110;
extern int128 menu_pages_block_242200;
extern int128 menu_pages_block_242210;
extern int128 menu_pages_block_2422a0;
extern int128 menu_pages_block_2422b0;
extern int128 menu_pages_block_2422c0;
extern int128 menu_pages_block_242390;
extern int128 menu_pages_block_242470;
extern int128 menu_pages_block_242480;
extern int128 menu_pages_block_2425a0;
extern int128 menu_pages_block_242640;
extern uint32 menu_pages_data_242670[4];
extern uint8 menu_pages_data_245580;
extern char * aEntity;
extern char * aCheatInventory;
extern char * aVehicleMenuOnl;
extern char * aResetBody;
extern char * aNoneNearby;
extern char aLuciaReplacedB[18];
extern char * aBagStow;
extern char * aSearchThisList;
extern char * aShow;
extern char * aCheatLaw;
extern char * aElsewhereInThe;
extern char * aSelectPedsInTh;
extern char * aPutM3uInModsTv;
extern char * aHelpText;
extern char * aBackUpYourSave;
extern char * aSpawnSomeFirst;
extern char * aEnableFirst;
extern char * aResetFaceFirst;
extern char * aArtist;
extern char * aReloadPlaylist;
extern char * aNoModelsInThis;
extern char * aRefreshList;
extern char * aWeaponDiscover;
extern char * aAnimalDiscover;
extern char * aVehicleDiscove;
extern char * aUntilGameResta;
extern char * aWaitingForTheN;
extern char * aStartScript;
extern char * aStopScript;
extern char * aReloadScript;
extern char * aKept;
extern char * aTrickShot;
extern char * aCurrent;
extern char * aAchievement;
extern char * aHealthIncremen;
extern char * aGameDefault;
extern char * aResetOutfit;
extern char * aPictureFit;
extern char * aWhoCanPlayIt;
extern char * aHoldAGunToEdit;
extern char * aGoToIt;
extern char * aLeftRight;
extern char * aNoModelsYet;
extern char aSquareOnACarSe[24];
extern char * aStatus;
extern char * aStopAllScripts;
extern char * aNotMoneyItemsO;
extern char * aNoOutfits;
extern char * aFacePresets;
extern char * aTollBoothPass;
extern char * aScars;
extern char * aDriftCars;
extern char * aTriceps;
extern char * aBiceps;
extern char * aRemoveAllTatto;
extern char * aActions;
extern char * aRescanFolderSt;
extern char * aNoStations;
extern char * aSongsOfAllStat;
extern char * aKeepEarlierAni;
extern char * aStopAllAnimati;
extern char * aStopAndForgetP;
extern char * aNoItems;
extern char aVehicleControl[17];
extern char * aNoChannels;
extern char * aChannels;
extern char * aLast10Models;
extern char * aApplyEyes;
extern char * aResetEyes;
extern char * aEyes;
extern char * aCustomSquareOn;
extern char * aTheGameAutosav;
extern char * aRemoveFromFavo;
extern char aAddedToModelCh[34];
extern char * aPictures;
extern char * aSkippedHudFram;
extern char aAnimsDictXNotL[40];
extern char * aSkippedFiles;
extern char * aNoPersonalVehi;
extern char * aGameReadyVehic;
extern char * aProperties;
extern char * aNoPicturesInDa;
extern char * aNoBodyguards;
extern char * aUpdateLeonidal;
extern char * aMods;
extern char * aForward30Secon;
extern char * aHudCommands;
extern char * aNoGunToEditInI;
extern char * aOutfitForAllNe;
extern char * aAllNearbyPeds;
extern char * aSelectedPeds;
extern char * aDeleteSpawnedP;
extern char * aAnimationsSqua;
extern char * aPutBackWhereIt;
extern char * aUnderBlur;
extern char * aThreatIndicato;
extern char aHttpError[11];
extern char * aError;
extern char * aEyeColor;
extern char * aResultsFor;
extern char * aCarryOnTheCros;
extern char * aCopyMp3sToData;
extern char * aCashCounter;
extern char aPoleEnter[11];
extern char * aToggleCharacte;
extern char * aNothingForThis;
extern char * aOther;
extern char * aSupercharger;
extern char * aAreaStinger;
extern char * aCannotReadTheP;
extern char * aStopGoodloader;
extern char * aCrossOnAScar;
extern char * aStationInEvery;
extern char * aNoneYetSquareO;
extern char * aCheatPowerup;
extern char * aPreviewOnMeBef;
extern char * aNoFavouritesYe_0;
extern char * aRelationship;
extern char * aNoneOnTheMap;
extern char * aUnloadMap;
extern char * aAttachTo;
extern char * aTurbo;
extern char * aMoreLocationsN;
extern char * aMoreFilesNotSh;
extern char * aMoreModsNotSho;
extern char * aMoreNotShown;
extern char * aUpDown;
extern char * aNothingWorn;
extern char * aWeapon_0;
extern char * aClearSelection;
extern char * aNextStation;
extern char * aPreviousStatio;
extern char * aNoSongsOnThisS;
extern char * aSongsOfThisSta;
extern char * aStation;
extern char * aStopAnimation;
extern char * aHealthFullNoti;
extern char * aRestockNotific;
extern char * aVehicleNotInTh;
extern char * aTelevision;
extern char * aRadioOn;
extern char * aOtherFpsPatchO;
extern char * aNothingIsSwitc;
extern char * aActivityWin;
extern char * aListChangedCho;
extern char * aCashTillOpen;
extern char * aHidden_0;
extern char * aScrollZoom;
extern char * aOrbitZoom;
extern char * aStream;
extern char * aWardrobeCam;
extern char * aGameChannel;
extern char * aFolderStations;
extern char * aLeonidaPlayerO;
extern char * aAirplayStation_0;
extern char * aCurrentModel;
extern char * aPickedModel;
extern char * aNoFavouritesYe_1;
extern char * aNotificationNe_0;
extern char * aAchievementSpe;
extern char * aCheatHeal;
extern char * aResetLookToSto;
extern char * aCheatClock;
extern char * aNotificationBo_0;
extern char * aNotificationBo;
extern char * aRightStick;
extern char * aPreviousTrack;
extern char * aSkipTrack;
extern char * aTrack;
extern char * aWeaponChangedG;
extern char * aUnloadBack;
extern char * aHipWidth;
extern char * aCheatCash;
extern char * aDetach;
extern char * aNextSong;
extern char * aPreviousSong;
extern char * aRepeatOneSong;
extern char * aSong;
extern char * aNothingIsPlayi;
extern char * aPlaying;
extern char * aNotRunning;
extern char * aRunning;
extern char * aOpening;
extern char * aResetHandling;
extern char * aRememberThisCa;
extern char * aFavoriteThisCa;
extern char * aCarSOwnHandlin;
extern char * aUseRememberedH;
extern char * aRadioIsOff;
extern char * aRadioOff;
extern char * aWearTakeOff;
extern char * aRimSize;
extern char * aArmorRemove;
extern char * aBagRemove;
extern char * aMove;
extern char * aNotificationPo;
extern char * aNotificationNe;
extern char * aOnThisSave;
extern char * aKeptInYourSave;
extern char * aChangeValue;
extern char * aSaveAsFavourit;
extern char * aCrossOnAFavori;
extern char * aCheatDeactivat;
extern char * aNoPlate;
extern char * aRandomPlate;
extern char * aAirplayAutoPau;
extern char * aAirplayPlayPau;
extern char aPlayPause[13];
extern char * aFurryNoPawsCla;
extern char * aActivityLose;
extern char * aPicture;
extern char aNoMarkerYetWai[32];
extern char * aEyeType;
extern char * aCrossOnAType;
extern char * aEarShape;
extern char * aOffline_0;
extern char * aResume_0;
extern char * aTime;
extern char * aGiveItBackToTh;
extern char * aStopsWithTheGa;
extern char * aRemoveSpoonerP;
extern char * aSaveHandlingTo;
extern char * aLoadHandlingFr;
extern char * aShuffle;
extern char * aCheatVehicle;
extern char * aSellVehicle;
extern char * aFavoriteCurren_0;
extern char * aNothingForThis_0;
extern char * aNoFavouritesYe;
extern char * aUnavailable;
extern char * aHeadScale;
extern char * aMovie;
extern char * aUndoLastChange;
extern char * aKeepFaceUntilO;
extern char * aRestoreUndoesT;
extern char * aCleavage;
extern char * aOnThisPage;
extern char * aMissionChoice;
extern char * aResetFace;
extern char * aAddAMod;
extern char * aRestoreEngineS;
extern char * aStickToGround;
extern char * aNoEngineSounds;
extern char * aCheatWorld;
extern char * aReleaseNpcToWo;
extern char * aMaxOutGold;
extern char * aReplayed;
extern char * aUnsupported;
extern char * aActivityComple;
extern char * aObjectiveCompl;
extern char * aSelected;
extern char * aStoryCharacter;
extern char * aHudSkipped;
extern char * aPossessThisPed;
extern char * aOrOnePed;
extern char * aNoSuchBodyguar;
extern char * aStreamed;
extern char * aLocked;
extern char * aCollisionWhile;
extern char * aShopClubMusic;
extern char * aCheatGeneric;
extern char * aMoveWithCamera;
extern char * aRotateWithCame;
extern char * aStartGoodloade;
extern char * aCustomTv;
extern char * aSharedHud;
extern char * aScenarioId;
extern char * aFurry2;
extern char * aFurry1;
extern char * aNoScriptsInPlu;
extern char * aThisCopyOfLeon;
extern char * aLookingForObje;
extern char * aLookingForVehi;
extern char * aReadingEngineS;
extern char * aLookingForPeds;
extern char * aReadingFolder;
extern char * aReadingTheWeap;
extern char * aLooking;
extern char * aReading_0;
extern char * aMInView;
extern char * aMDeadInView;
extern char * aListCut;
extern char * aVariant_0;
extern char * aOutfitPresetsD;
extern char * aOutfitChangerD;
extern char * aAnimationsPlay;
extern char * aMaxOutBestPart;
extern char * aSaveCurrentOut;
extern char * aNotAvailableNo_0;
extern char * aWardrobeCamRig;
extern char * aLeonidaPlayerN;
extern char * aRadioOnFootHea;
extern char * aNeedsTheLoader_0;
extern char * aStylesWholeCar;
extern char * aBulletproofArm;
extern char * aFurry2Wrap;
extern char * aWeaponEditorIt;
extern char * aMission_1;
extern char * aMDriven;
extern char * aConsumablesItU;
extern char * aSizeCm;
extern char * aRaiseM;
extern char * aDistanceM;
extern char aAirstrikeGunSh[29];
extern char * aTargetGuard0Al;
extern char * aSeekStepL2R2On;
extern char * aReadErrorSeeMe;
extern char * aAirplayReceive;
extern char * aLeonidaPlayerH;
extern char * aOff_1;
extern char * aWornItemsCross;
extern char * aFurry1Alternat;
extern char * aFoundAllTypesH;
extern char * aReplayPressTwi;
extern char * aPlateTextPs5Ke;
extern char * aRowNotFound;
extern char * aFixed;
extern char * aNearbyObjectsA;
extern char * aNearbyVehicles;
extern char * aNearbyPedsAllT;
extern char * aAirplayNothing;
extern char * aBoneMeOrPed;
extern char * aMDead;
extern char * aPeakMemoryKib;
extern char * aTotalVmMemoryK;
extern char * aMFontColorFfd2;
extern char * aStepL1R1;
extern char * aSeeThrough;
extern char * aEyeSize;
extern char * aPlayerSize;
extern char aVehicleSize[17];
extern char * aVolume;
extern char * aTopSpeed;
extern char * aFavorites;
extern char * aCharacter;
extern char aDamagePack[14];
extern uint8 * menu_pages_data_2652bd;
extern char * menu_pages_text_2652cc;
extern char * aFolderStation;
extern char * aModel;
extern char * aAttachToPed;
extern char * aHttp;
extern char * menu_pages_text_265494;
extern uint8 menu_pages_data_26f934;
extern uint16 data_270d60[304];
extern uint16 data_270fc0[160];
extern uint16 data_2729b0[84];
extern uint8 data_272ba0;
extern uint8 menu_pages_data_278414;
extern uint8 menu_pages_data_27e8f0[80];
extern uint8 menu_pages_data_27e940;
extern uint8 menu_pages_data_27e94b;
extern uint8 menu_pages_data_27e950;
extern uint8 menu_pages_data_27e953;
extern uint8 menu_pages_data_27e958;
extern uint8 menu_pages_data_27e95c;
extern uint16 menu_pages_data_27e970[24];
extern uint8 menu_pages_data_27f570;
extern uint8 menu_pages_data_27f657[25];
extern uint8 menu_pages_data_2803d0;
extern uint8 menu_pages_data_2803e0;
extern uint32 menu_pages_data_280420[251];
extern int menu_pages_data_28080c[17];
extern uint8 menu_pages_data_28087c;
extern int menu_pages_data_280898[41];
extern uint8 menu_pages_data_28174c;
extern uint8 menu_pages_data_281758;
extern uint8 menu_pages_data_281774;
extern uint8 menu_pages_data_281790;
extern uint32 menu_pages_data_2817b0[6];
extern uint8 menu_pages_data_2817c8;
extern uint32 menu_pages_data_2817e0[11];
extern int * menu_pages_data_28180c;
extern uint32 menu_pages_data_281820[8];
extern uint32 menu_pages_data_281840[5];
extern uint8 menu_pages_data_281854;
extern int * menu_pages_data_281864;
extern uint32 menu_pages_data_281880[6];
extern int * menu_pages_data_281898;
extern int * menu_pages_data_2818a8;
extern uint32 menu_pages_data_2818c0[8];
extern uint32 menu_pages_data_2818e0[8];
extern uint8 menu_pages_data_281900;
extern uint8 menu_pages_data_281920;
extern int * menu_pages_data_281934;
extern uint32 menu_pages_data_281940[4];
extern uint32 menu_pages_data_281950[24];
extern uint8 menu_pages_data_281a18;
extern uint32 menu_pages_data_281a20[5];
extern int menu_pages_data_281a34[7];
extern uint8 menu_pages_data_281a84;
extern uint32 menu_pages_data_281a8c[3];
extern int menu_pages_data_281a98[3];
extern int menu_pages_data_281aa4[7];
extern uint8 menu_pages_data_281ac0;
extern uint8 menu_pages_data_281b90;
extern uint32 menu_pages_data_281c00[28];
extern uint8 menu_pages_data_281c70;
extern uint32 * menu_pages_data_281cb0;
extern uint32 menu_pages_data_281cdc[5];
extern uint8 menu_pages_data_281cf0;
extern uint8 menu_pages_data_281d20;
extern uint32 menu_pages_data_282070[24];
extern uint8 menu_pages_data_2c742c;
extern int64 current_menu_page;  // number of the menu page shown, with a second value above it
extern int menu_page_subgroup;  // sub group of the open page, -1 for none
extern int menu_subgroup_row_count;  // number of rows in the open sub group
extern int outfit_changer_model_group;  // which of the two character model groups is listed
extern int selected_mission_index;  // index of the mission chosen in the list
extern int int_2caf90;
extern char * aAnyPickBelow;
extern int selected_list_owner_id;  // item whose sub list is open, -1 for none
extern int current_radio_station_index;  // index of the chosen radio station
extern int int_2cb3b0;
extern char ** menu_pages_pointer_2cb8d0;
extern int64 menu_pages_long_2cb8e8;
extern uint8 * menu_pages_pointer_2cb8f0;
extern int menu_pages_int_2cb8f8;
extern char menu_pages_byte_2cb8fc;
extern char menu_pages_byte_2cb8fd;
extern int menu_pages_int_2cb900;
extern Vec256 menu_pages_data_2cb904;
extern int int_2cb938;
extern int vehicle_list_range;  // start and count of the listed vehicle entries
extern int teleport_entry_count;  // number of loaded teleport entries shown
extern int teleport_entry_total;  // total number of entries in the teleport file
extern int selected_item_category;  // clothing category open in the list
extern int selected_item_group;  // item group open, below 1024
extern int selected_brand_group;  // second item group open in the list
extern int wardrobe_entry_count;  // number of wardrobe entries listed
extern int64 wardrobe_group_data;  // data block of the wardrobe groups
extern int64 wardrobe_name_table;  // entry names, 96 bytes each
extern int option_list_page_id;  // which option list is open
extern uint8 page_row_marks[112];  // byte mark per listed row
extern int64 page_entry_list;  // list of page entries, 32 bytes each
extern uint8 data_2e2270[128];
extern int64 long_2e22f0;
extern int selected_first_table_list;  // list of the first name table that is open
extern int selected_second_table_list;  // list of the second name table that is open
extern int int_2e2418;
extern int picked_vehicle_count;  // number of picked vehicles
extern uint8 data_2ebcf0[112];
extern int int_2ebd60;
extern int64 long_2ebd68;
extern uint8 data_2ebd70[112];
extern int spawned_history_count;  // number of rows in the spawned history page
extern int extra_catalog_category_count;  // added to the catalog category count
extern int64 spooner_catalog_categories;  // pointer to 32-byte category records
extern int selected_object_page_flag;  // cleared on select, changes rows of a special page
extern int int_2ed6c4;
extern int int_2ed6d8;
extern int int_2ed6dc;
extern int int_2ed718;
extern int64 long_2ed720;
extern int int_2ed728;
extern int has_selection_extra_rows;  // adds page condition flag, cleared on select
extern uint8 data_2ede50;
extern uint8 data_2ee658;
extern uint8 menu_pages_data_2ee65c;
extern int guard_list_row_count;  // number of rows in the guard list page
extern uint8 data_2efc70;
extern int vehicle_part_order_count;  // number of entries in the ordered part list
extern int int_2efe94;
extern uint8 vehicle_part_order[128];  // part indexes in the order rows are shown
extern int vehicle_part_group_counts[];  // per group counters for part rows
extern int handling_vehicle_record_id;  // value read from a record, shown in handling rows
extern int handling_file_row_value;  // flag shown on a handling page row
extern int64 weapon_mod_option_list;  // pointer to the mod options of a slot
extern int radio_station_count;  // number of rows in the sorted station list
extern int radio_list_page_id;  // page the sorted radio list was built for
extern uint8 radio_station_order[144];  // station indexes in shown order
extern int64 radio_station_names;  // pointer to list of station name pointers
extern int radio_track_count;  // number of rows in a radio list
extern int tv_page_switch;  // switch shown on a television menu page
extern char byte_2f2edd;
extern int spawn_file_progress_count;  // done count compared with total
extern int spawn_file_total_count;  // total entries of the spawn file
extern int int_2f59e0;
extern int menu_pages_int_2f6664;
extern int open_vehicle_list_id;  // index of 24-byte list records for a page
extern int catalog_list_mode;  // switches between two catalog page layouts
extern int label_group_id;  // index of label groups for the open page
extern int open_item_category;  // category id of the item page
extern int vehicle_part_page_id;  // part page id, up to 8 are special
extern int open_model_list_id;  // index into 24-byte model list records
extern int edited_weapon_index;  // weapon whose options page is open
extern int option_page_row_base;  // row count is this plus five
extern uint8 vehicle_class_has_entries[24];  // byte per vehicle class marking it non-empty
extern int int_2f66bc;
extern int open_entry_type;  // entry type listed on the open page
extern int selected_list_entry;  // chosen entry, negative means none
extern int64 menu_shared_list_data;  // pointer to block with a list count
extern uint8 menu_pages_data_2f6770[32];
extern uint32 menu_pages_data_2f67b0[4];
extern uint8 menu_pages_data_2f67c0[128];
extern int64 menu_pages_long_2f6860;
extern int64 menu_pages_long_2f6868;
extern int64 menu_pages_long_2f6870;
extern uint32 favourite_slot_values[5];  // second values stored per favourite slot
extern int64 long_2f6a28;
extern int64 long_2f6a30;
extern uint8 menu_pages_data_2f6a38;
extern int theme_toggle_values[];  // two theme option values shown as rows
extern uint8 theme_second_values;  // per variant theme values set by options
extern uint32 theme_custom_colors[4];  // colour values compared and set by themes
extern char * page_row_text_buffer;  // text buffer built for a page row
extern char * menu_pages_byte_2f6ce0;
extern uint8 menu_pages_data_2f6d10;
extern uint8 menu_pages_data_2f6d31;
extern int64 long_2f6db8;  // pointer to hashed 48-byte name slots
extern int menu_pages_int_2f6dc0;
extern int menu_pages_int_2f6dc4;
extern uint8 page_item_marked_bytes[128];  // byte per item of the open page
extern int menu_pages_int_2f6e50;

// ---- Menu Search ----
extern char * aSearchGoPDRD;
extern char * menu_search_data_26c2a0;
extern int page_index_build_cursor;  // progress of building the page search index
extern int category_model_starts[];  // start of each category in the model table
extern int menu_search_int_2e10dc;
extern int menu_search_int_2e10e0;
extern int64 long_2f36f8;
extern int page_index_build_limit;  // row count target of the page search index
extern int page_index_build_position;  // position of the incremental index build
extern int page_index_build_step;  // progress value of the page index build
extern int64 page_index_built_bits;  // bits collected while indexing a page
extern int64 long_303208;
extern uint8 menu_search_data_303240;

// ---- Menu Widgets ----
extern uint8 loc_1E0F8;
extern uint8 * pointer_224640;
extern char * pointer_224670;
extern char * pointer_23d080[9];
extern uint8 menu_widgets_pointer_23ee60;
extern char menu_widgets_data_240ae4[4];
extern double menu_widgets_data_241af0[2];
extern double menu_widgets_data_241fb0[2];
extern double data_242150[4];
extern double menu_widgets_data_2425c0[6];
extern uint8 data_242870[8];
extern char * aColourPickerDI;
extern char * aCimgLoaderU;
extern char * aFlashNetUrlreq;
extern char aLoadonstart[12];
extern char * aPFontFaceFont;
extern char * aTextheight;
extern char * aFrames30Fps;
extern char * aStep_0;
extern char * aOn_0;
extern char * aOff_0;
extern char aAlertHaloPulse[17];
extern char * aScanWithYourPh;
extern char * aDisable;
extern char * aEnable;
extern char * aCimgReloadInTh;
extern char aHighEnd[9];
extern char * aPreviewChromeS;
extern char * aBlip;
extern char * aXFontP;
extern char * aImg01936745588;
extern char * menu_widgets_text_25fe7b;
extern char * aGfxBlipNoTextu;
extern char * aFontColor_0;
extern char * aFontSize;
extern char aPAlignCenterFo[46];
extern char * aId;
extern char * text_2656a1;
extern char menu_widgets_text_2656a6[5];
extern char aPlainText[13];
extern char vehicles_text_2656bc[5];
extern uint8 * menu_widgets_data_278fe8;
extern char * aPadRight;
extern uint32 data_2bf270[28];
extern uint8 data_2c4cb0[1648];
extern uint32 menu_widgets_data_2c5940[7];
extern uint32 menu_widgets_data_2c5c68[6];
extern uint8 menu_widgets_data_2c5c80[24];
extern uint32 theme_palette_colors[12];  // table of preset colors
extern Vec256 theme_color_slots;  // block of colors used by the menu and pickers
extern int vehicle_paint_color_setting;  // color value being edited for vehicle paint
extern int text_panel_page_id;  // page the rich text panel was drawn for
extern int int_2cc418;
extern int menu_widgets_int_2cd2b8;
extern int64 vehicle_preview_table;  // table of vehicle preview pictures
extern int picked_timecycle_color;  // color picked with its kind in the top byte
extern int int_2f34f0;  // colour picker active state
extern int int_2f350c;
extern Vec256 colour_picker_state;  // block of picker values and colour
extern int int_2f35d4;
extern int picker_edited_colour_slot;  // theme colour slot index plus one being edited
extern int menu_widgets_int_2f3a74;
extern int picker_preview_colour_slot;  // theme colour slot index plus one with preview
extern int menu_widgets_int_2f3a7c;
extern int64 thirdparty_mods_data;  // pointer to third party mods page data
extern int rich_text_rows_per_page;  // row count measured by text panel
extern int text_view_page;  // current page of the text view
extern int text_view_line_width;  // width or line count used to wrap text
extern int int_30d57c;
extern uint8 data_318170;
extern int int_318360;
extern int128 block_31837c;
extern int int_31838c;
extern int64 description_panel_object;  // nonzero when the description panel exists
extern int menu_widgets_int_3183a4;
extern int64 long_31c4c0;
extern int menu_widgets_int_31c894;
extern int64 long_31c898;
extern int64 menu_widgets_long_31cfc8;
extern int64 menu_widgets_long_31d620;
extern Vec256 menu_widgets_block_31d628;
extern Vec256 menu_widgets_block_31d658;
extern Vec256 menu_widgets_block_31d688;
extern int menu_widgets_int_31d6b8;
extern char is_preview_panel_requested;  // set by picture grid, read by preview panel
extern char menu_widgets_byte_31d6bd;

// ---- Missions ----
extern float data_243c90[2];
extern char missions_data_2469e0[4];
extern char * aItIsOnItsWayAl;
extern char * aMissionReplay;
extern char * aVaultDoorXFlag;
extern char * aNoRoadNearYou;
extern char * aGetOutOfTheOld;
extern char * aAMechanicIsBri;
extern char * aFilmTheStormTo;
extern char * aWeazelNewsHasN;
extern char * aInTips;
extern char * aWeazelNewsSays;
extern char * aThereIsNoContr;
extern char * aImap;
extern char * aMission;
extern char * aThisOneIsTaken;
extern char * aNoFootageYetFi;
extern char * aAVehicleIsStil;
extern char * aAllNoneOfThese;
extern char * aPickThemUpByCa;
extern char * aOneContractAtA;
extern char * aGameCompleted;
extern char * aStranded;
extern char * aRankUp;
extern char * aYouReLive;
extern char * aContractDone;
extern char * aChaseVehicle_0;
extern char * aContractExpire;
extern char * aStreamEnded;
extern char * aSomebodyIsStra;
extern char * text_26511b;
extern char * aTipped;
extern char * missions_text_265135;
extern char * missions_text_26513a;
extern char menu_draw_text_26513e[4];
extern char * aPeakViewers;
extern uint8 data_278410[4];
extern uint8 missions_data_2791b4;
extern uint8 missions_data_2791cc;
extern uint8 missions_data_279a00;
extern uint8 data_2ca958;
extern uint8 door_state_keys;  // key table of deleted or door entity states
extern uint8 door_state_values;  // value table of deleted or door entity states
extern int selected_mission_category;  // category of the mission list open
extern int64 door_table_base;  // base value of the door tables
extern int64 storm_job_table;  // data table of the storm job
extern int64 storm_job_settings;  // settings record of the storm job
extern int64 storm_position_xy;  // x and y of the storm
extern int64 storm_job_title_text;  // text string of the storm job
extern int64 storm_elapsed_seconds;  // seconds counted for the storm
extern int storm_job_clock;  // float time counted by the storm job
extern int storm_distance_to_player;  // flat distance to the storm
extern int64 storm_countdown_values;  // float timers of the storm job
extern int64 long_2ec10c;
extern int missions_int_2ec114;
extern int missions_int_2ec118;
extern int64 long_2ec11c;
extern int storm_passed_count;  // count checked against 2 in the storm job
extern int storm_hit_state;  // state set by the storm job update
extern int storm_job_start_time;  // value taken at the start to measure duration
extern int64 weather_long_2ec130;
extern int storm_area_blip;  // blip placed at the storm position
extern int storm_target_blip;  // second blip of the storm job
extern int64 storm_job_stage;  // stage values of the storm job, 0 when idle
extern int int_2ec158;
extern int int_2ec188;
extern int storm_event_timer[];  // float timer advanced per frame in storm job
extern int storm_intensity_level;  // float ramped up to 1.5 during storm chase
extern int64 missions_long_2ec194;
extern int missions_int_2ec19c;
extern int64 storm_job_score;  // float total accumulated in storm job, read at job end
extern int64 missions_long_2ec1a8;
extern int int_2ec1b0;
extern int int_2ec1b4;
extern int missions_int_2ec1b8;
extern int missions_int_2ec1bc;
extern int storm_job_state;  // nonzero while a storm job message state is active
extern uint8 missions_data_2ec1c4;
extern int missions_int_2ec244;
extern uint8 missions_data_2ec4f4;
extern uint8 missions_data_2ec668;
extern char missions_byte_2ec788;
extern uint8 missions_data_2ec7a8;
extern uint8 missions_data_2ec848;
extern int chat_line_write_index;  // running index of generated chat lines
extern int chat_line_second_write_index;  // second running index of generated chat lines
extern int storm_job_event_count;  // counter bumped by job messages and chat lines
extern int missions_int_2ec8a4;
extern int storm_chase_request;  // value set by menu option, blocks or starts storm chase
extern int64 storm_job_finished_state;  // job flags set when storm job ends
extern int64 storm_target_position;  // world position the job blip is placed at
extern int storm_target_height;  // third coordinate of the storm target position
extern int int_2ec924;
extern uint32 storm_job_blip;  // map blip handle of the storm job target
extern int64 storm_driver_task_state;  // job ped state flags, set when ped is sent to a point
extern int64 storm_ped_destination;  // point the job ped was sent to
extern int missions_int_2ec940;
extern int storm_job_step_started_at;  // clock value saved when a job step begins
extern int storm_job_extra_blip;  // second blip handle removed when job messages clear
extern uint128 job_slot_entity_handles[4];  // table of 16-byte entity handles per job slot
extern uint64 * storm_job_ped_handle;  // entity handle of the ped used in the storm job
extern int64 storm_shared_job_block;  // pointer to shared job data, two records of 2552 bytes
extern int storm_shared_job_index;  // current record index or status for the job block
extern int storm_job_payout;  // money amount shown at job end
extern uint8 job_offer_table;  // list of generated job offers
extern uint128 missions_data_2ec9d0;
extern uint128 missions_data_2ec9e4;
extern uint8 data_2ec9f4;
extern int128 chosen_job_offer;  // offer record used by the running storm job
extern int missions_int_2eca14;
extern int missions_int_2eca18;
extern int int_2eca1c;
extern int64 job_player_stats;  // stored totals used for job rank
extern int missions_int_2eca28;
extern int int_2eca2c;
extern int64 long_2eca30;
extern int64 job_rank_table;  // pointer to table with rank thresholds
extern int64 menu_job_work_area;  // pointer to work memory holding job and guard entities
extern int int_2eca5c;
extern int64 job_spawn_shared_state;  // pointer to state shared with spawn and bodyguard requests
extern int storm_job_elapsed_total;  // total added to during the storm job
extern int storm_job_money_earned;  // running money total of the storm job
extern int int_2ecc50;
extern int missions_int_2ecc54;
extern int job_slot_model_bits;  // bit per job slot marking a particular model
extern int int_2ecc5c;
extern int64 vault_door_records;  // pointer to vault door state table
extern int int_2f43e8;
extern int64 collectibles_item_table;  // pointer to 120-byte collectible records

// ---- Movement ----
extern int128 movement_block_241500;
extern int128 movement_block_2416f0;
extern int128 block_241b90;
extern int128 movement_block_241df0;
extern int128 movement_block_242380;
extern float movement_data_2428d0[2];
extern uint8 movement_data_242d98;
extern float data_2438b8[2];
extern float movement_data_243eb0[2];
extern float movement_data_244148[2];
extern uint8 movement_data_244200[8];
extern float movement_data_244430[2];
extern uint8 movement_data_244438;
extern Vec256 movement_block_244dc0;
extern char * aDiveUpClipXX;
extern char * aAutoDodgeUFram;
extern char * aBlow;
extern char * aDiveEndDStateD;
extern char * aDiveSweptSomeb;
extern char * aDiveSlideStopp;
extern char * aDiveDownAfterD;
extern char * aAWall;
extern char * aPayne;
extern char aSlideAndShootd[21];
extern char * aAnEdge;
extern char * aSlide;
extern char * aDiveSSpeedDCmS;
extern char * aSuperJumpFallW;
extern char * aDiveFocusMeter;
extern char * aDiveFeetIkMode;
extern char * aAutoDodgeUSXDC;
extern char aCopyAndGrab[14];
extern uint8 movement_data_27d048;
extern uint8 movement_data_27d054;
extern uint8 movement_data_27d060;
extern uint32 movement_data_2c9050;
extern int movement_int_2cb4f4;
extern int64 dive_pose_skeleton;  // skeleton that the dive pose is applied to
extern int int_2cd9d0;
extern uint8 movement_data_2cda10;
extern int128 movement_block_2cdaf0;
extern int128 movement_block_2cdb00;
extern int128 movement_block_2cdb40;
extern int int_2cdb5c;
extern int is_emote_targeting_active;  // emote state that blocks other actions
extern int weapon_effect_flags;  // bits of weapon effects and damage options
extern int int_2ebbe8;
extern int128 super_jump_guard_ped;  // ped handle watched after a super jump
extern int64 super_jump_guard_state;  // state words of the fall guard
extern int movement_int_2edf68;
extern int64 jump_task_address;  // movement task whose jump values are tuned
extern int jump_original_value_low;  // lower bound of the value being overridden
extern int64 jump_override_value_cap;  // upper value written to movement task
extern int movement_speed_option;  // chosen speed setting, zero means off
extern int movement_speed_mode;  // mode value, 10 is a special case
extern Vec256 block_2edfe4;
extern Vec256 block_2ee004;
extern Vec256 block_2ee024;
extern int int_2ee044;
extern int int_2ee048;
extern int int_2ee04c;
extern int int_2ee068;
extern int int_2ee06c;
extern int is_dive_move_active;  // nonzero while dive blocks camera and menu actions
extern int int_2f1ad0;
extern int64 movement_long_2f1b08;
extern int64 movement_long_2f1b10;
extern int movement_int_2f1b20;
extern int movement_int_2f1b28;
extern int auto_dodge_started_at;  // clock value of the last auto dodge
extern int auto_dodge_count;  // number of dodges in the current window
extern int int_2f1b34;
extern int int_2f1b38;
extern int is_scenario_on_ped_active;  // set while a scenario runs, blocks dive
extern int is_dive_move_enabled;  // dive switch checked with a second dive setting
extern int dive_move_mode;  // dive setting with value 2 treated specially
extern int128 dive_state;  // current stage of the dive move
extern int dive_speed;  // dive speed value updated by physics
extern int128 dive_progress_values;  // floats of accumulated dive progress
extern int64 dive_animation_phase;  // phase value of the dive animation
extern int64 dive_previous_phase;  // phase saved when the dive state changes
extern int dive_entry_speed;  // speed saved when the dive state changes
extern int64 dive_blend_weights;  // blend values from smoothstep during dive
extern int64 diving_ped;  // ped handle that is diving
extern int64 movement_long_2f4218;
extern int128 dive_direction;  // horizontal direction vector of the dive
extern int dive_current_height;  // height of the diving ped
extern int dive_ground_height;  // start height minus clearance
extern int dive_height_above_start;  // height relative to the dive ground level
extern int64 dive_height_correction;  // offset subtracted from the dive height
extern int dive_heading;  // heading angle of the dive in radians
extern int dive_start_lean_value;  // one if moving fast at dive start
extern int movement_int_2f424c;
extern int64 movement_long_2f4250;
extern int movement_int_2f4258;
extern int dive_entry_flat_speed;  // speed measured at dive start
extern int64 movement_long_2f4260;
extern int64 dive_aim_offsets;  // offsets applied to camera and arms in dive
extern int movement_int_2f4270;
extern int movement_int_2f4274;
extern int movement_int_2f4278;
extern int dive_step_started_at;  // clock value saved during the dive
extern int dive_last_active_frame;  // frame of the last dive update
extern int movement_int_2f4288;
extern int dive_animation_dictionary;  // first value given to the dive animation
extern int dive_animation_name_id;  // second value given to the dive animation
extern int movement_int_2f4294;
extern int dive_time_scale_divisor;  // divisor of the forced slow motion during dive
extern int dive_focus_drain_state;  // focus drain state while diving, 2 treated specially
extern int is_dive_second_mode;  // whether dive mode setting equals 2
extern int dive_shot_count;  // counter advanced during dive, cleared at end
extern int128 movement_block_2f42b0;
extern int dive_start_move_speed;  // speed value at dive start
extern int dive_lean_offset;  // value passed into the body pose
extern int movement_int_2f42c8;
extern int dive_weapon_hash;  // weapon used for firing during a dive
extern int dive_last_shot_at;  // clock value of the last shot in a dive
extern int dive_blend_value;  // value set by set_dive_blend_value
extern int movement_int_2f42d8;
extern int64 movement_long_2f42dc;
extern int movement_int_2f42e4;
extern int dive_aim_rotation_weight;  // positive value enables dive aim rotation
extern Vec256 movement_data_2f42f0[6];
extern int movement_int_2f4868;
extern uint8 movement_data_2f4870;
extern int movement_int_2f4878;
extern int movement_int_2f487c;
extern int movement_int_2f4880;
extern int64 movement_long_2f4884;
extern int movement_int_2f488c;
extern int64 movement_long_2f4890;
extern int movement_int_2f4898;
extern int64 movement_long_2f48a8;
extern int64 movement_long_2f48b0;
extern int movement_int_2f48c0;

// ---- Natives ----
extern Vec256 natives_block_225380;
extern uint8 natives_data_243368;
extern Vec256 natives_block_245060;
extern int natives_int_2c90c0;
extern int64 native_pointer_key;  // key that hides game pointers by xor
extern int64 native_being_invoked;  // native currently being called
extern int64 natives_long_2d39d8;
extern int requested_resource_count;  // number of requested script resources
extern uint128 requested_resource_list[12];  // list of requested script resources
extern uint8 natives_data_2eb498;
extern int natives_int_2eb4a0;
extern int natives_int_2eb4a8;
extern uint128 * natives_data_2eb4c0;
extern int looped_effect_retry_at;  // clock value 30 ticks ahead for looped effect
extern int64 native_screen_point;  // point returned by get_native_screen_point

// ---- Notifications ----
extern uint64 notifications_data_2245b0[14];
extern char * pointer_23a100[11];
extern int128 notifications_block_2416e0;
extern float notifications_data_244578[2];
extern char aSColorGreyS[22];
extern char * aColor;
extern char * aLeonida_0;
extern uint8 notifications_data_266558[8];
extern uint32 notifications_data_266560[8];
extern uint8 notifications_data_2c1320;
extern uint8 notifications_data_2c1340;
extern int notifications_int_2cb894;
extern uint32 data_2d39e0[4];
extern uint32 data_2d39f0[4];
extern uint8 data_2d42ec;
extern char byte_2d43dc;
extern int refusal_message_count;  // count of refusals shown for blocked options
extern int notifications_int_2d4420;
extern int int_2d4424;
extern int int_2d4428;
extern int int_2d442c;
extern int notifications_int_2d4434;
extern int int_2d4438;
extern int notifications_int_2d443c;
extern uint8 notifications_data_2e3340;
extern uint8 notifications_data_2e3390;
extern int64 notifications_long_2e33e0;
extern int64 notifications_long_2e33e8;
extern int64 notifications_long_2e33f0;
extern int64 notifications_long_2e33f8;
extern int128 notifications_block_2e3400;
extern int128 online_feed_state;  // messages and player names of the online feed
extern int notifications_int_2ea868;
extern int notifications_int_3024a4;
extern uint8 notifications_data_303450;
extern uint8 notifications_data_303520;
extern uint8 notifications_data_303548;

// ---- Online Combat ----
extern uint32 data_222510[40];
extern char aP0[5];
extern int128 online_combat_block_241410;
extern int128 online_combat_block_241ab0;
extern int128 block_241c40;
extern int128 block_242010;
extern int128 online_combat_block_242360;
extern float online_combat_data_242ec0[2];
extern uint8 online_combat_data_243478;
extern uint8 online_combat_data_244260;
extern Vec256 online_combat_block_244ca0;
extern char * aRvPvpBodiesPvp;
extern char * aPlayBlast;
extern char * aPlayShot;
extern char * aPlayCarHit;
extern char * aPlayFlight;
extern char * aBoomDSStunGunH;
extern uint8 online_combat_data_272d70;
extern uint64 online_combat_data_272f00[12];
extern uint8 online_combat_data_272f60;
extern uint32 online_combat_data_272f90[9];
extern uint8 online_combat_data_273050;
extern int online_damage_counters[];  // counters of online events and damage
extern int64 online_hit_table;  // table of recently hit entities
extern int64 online_scale_table;  // scale entries of remote entities
extern int64 outgoing_hit_events;  // queue of hit events to send
extern int64 remote_model_table;  // table of models used by remote players
extern int64 online_local_packet;  // data block of the local player sent online
extern uint8 online_combat_data_2eb8a0;
extern int64 online_combat_long_2eb8c4;
extern int online_combat_int_2eb8d0;
extern int64 online_combat_long_2eb8d8;
extern char online_combat_byte_2eb8e8;
extern int64 online_combat_long_2eb8f0;
extern int64 online_combat_long_2eb908;
extern int64 online_combat_long_2eb910;
extern int64 online_combat_long_2eb918;
extern int64 online_combat_long_2eb964;
extern int64 online_combat_long_2eb970;
extern char online_combat_byte_2eb97c;
extern int64 online_combat_long_2eb988;
extern int online_combat_int_2eb990;
extern int online_combat_int_2eb994;
extern int64 online_combat_long_2eb998;
extern int online_combat_int_2eb9a0;
extern char online_combat_byte_2eb9a4;
extern int16 online_combat_short_2eb9a9;
extern Vec256 online_combat_block_2eb9b0;
extern int128 online_combat_block_2eb9e0;
extern int128 online_combat_block_2eb9f0;
extern uint8 online_combat_data_2eba00;

// ---- Online Look ----
extern int128 online_look_block_241f00;
extern float online_look_data_243128[2];
extern float online_look_data_2433f0[2];
extern char * aFightDPlaysXAf;
extern char * aRvPropsDIsGive;
extern char * aFightModelXSty;
extern char * aTakenNow;
extern char * aNoNotHit;
extern char * aWereHit;
extern char * aBodyFight;
extern char * aBodyBlasts;
extern char * aBodyProps;
extern char * aBodyGuns;
extern char * aChangedToHis;
extern char * aStrikes;
extern char * aFightDOverDXWe;
extern char * aFightDSawUsTak;
extern char * aRvPropsDSBodyP;
extern char aNotWorn[9];
extern char aMreplayXRowDNo[28];
extern char aPortalViewTheP_0[41];
extern char aFightDSUsWithX[49];
extern char * aBodyLook;
extern char * aRvPropsDSXInSl;
extern char * aBodyPose;
extern char * aMayNotStrike;
extern char * aBodyBlood;
extern char * aWereNotTouched;
extern char * aBlockedOrDodge;
extern char * aFightDCostsUsD;
extern char * aRvLookDDOfDCon;
extern char * aWeFallOrClimb;
extern char * aRvOutfitDDOfDP;
extern char * aRvPropsDSXHang;
extern uint8 data_2727e4;
extern uint8 online_look_data_272fb4[6];
extern uint8 online_look_data_273008[10];
extern uint8 online_look_data_273012;
extern int int_2e2554;
extern int int_2e2558;
extern uint8 remote_prop_slots[144];  // slots of props of remote players
extern int wound_healing_mode;  // setting for wounds and healing
extern uint8 online_look_data_2eb600;
extern int online_look_int_2eb710;
extern int online_look_int_2eb714;

// ---- Online Players ----
extern uint8 loc_11B0C;
extern uint8 loc_14F10;
extern uint8 loc_14F18;
extern uint8 loc_14F20;
extern uint8 loc_15324;
extern uint8 loc_19338;
extern uint8 loc_1934C;
extern uint64 online_players_data_2224e0[6];
extern int128 block_240d60;
extern int128 block_2412c0;
extern float online_players_data_242790[2];
extern int64 online_players_long_242a00;
extern uint8 online_players_data_242d90;
extern float online_players_data_243000[2];
extern float online_players_data_2435e0[2];
extern float online_players_data_243dd0[2];
extern char * online_players_text_246b8b;
extern char * aBodyCarry;
extern char * aGoneAlready;
extern char * aYou;
extern char * aItsPedWasLost;
extern char * aHost;
extern char * aRvOutfitDTheGa;
extern char * aTheyLeft;
extern char * aWaypointSet;
extern char * aOpenToOurShots;
extern char * aBodyArmsHits;
extern char * aPacketLoss;
extern char * aBodyDress;
extern char * aPlayers;
extern char aAirplayRadioLe[128];
extern char * aRvOutfitTheGam;
extern char * aKilledByS;
extern char * aRvOutfitDStand;
extern char * aRvOutfitDDetai;
extern char * aServer;
extern char * aTheGameDidnTSe;
extern char * aNoFreeSeatInTh;
extern char * aInTheirCar;
extern char * aBodyCar;
extern char * aBodiesPvp;
extern char * aNoOutfitLeftFo;
extern char * aDestinationIsN;
extern char * aLoadingTheDest;
extern char * aRvDriveBodyOfD_1;
extern char * aRvDriveBodyOfD_0;
extern char aFilmATornadoWi[26];
extern char * aRvOutfitDWears;
extern char * aTheirBodyIsSti;
extern char * aPing;
extern char * aYouKilledYours;
extern char * aRvOutfitTheGam_0;
extern char * aTheyHaveNoCarH;
extern char * aDestinationDid;
extern char aConsCarryXProp[35];
extern char * aHisListHasNotC;
extern char * aNotWornDressed;
extern char * aKilledByThePol;
extern char * aBodyPlace;
extern char * aTeleported;
extern char aRwheelListClos[20];
extern char * aRespawned;
extern char * aYouDied;
extern char * aHisOwnLoad;
extern char * aSArea;
extern char * aYourArea;
extern char a18[4];
extern char * online_players_text_25fe58;
extern char * aRvOutfitOffRvf;
extern char * aRvBodyOfDSS;
extern char * aFell;
extern char * aRvDriveBodyOfD;
extern char * aRvRulesFocusBa;
extern char * aRvRulesFocusOf;
extern char * aRvPvpBodyDSGro;
extern uint32 online_players_data_272ee0[8];
extern uint8 online_players_data_272f78[24];
extern int online_players_int_2ca928;
extern int online_players_int_2cedac;
extern int online_players_int_2cedc4;
extern int online_players_int_2cedc8;
extern int online_players_int_2cedf8;
extern int online_players_int_2cedfc;
extern int64 online_player_table;  // table of online players
extern int64 remote_attachment_table;  // table of attachments of remote players
extern int64 online_sync_data;  // data block of the online synchronisation
extern uint8 remote_vehicle_records[10240];  // remote vehicle records, 320 bytes each
extern Vec256 remote_driven_vehicle_state;  // block with the vehicle driven remotely
extern int64 online_blip_records;  // records of blips of online players
extern int online_player_action_data;  // data of actions on online players
extern char is_player_action_active;  // set while an online player action runs
extern int online_players_int_2e8ea8;
extern int64 online_player_bodies;  // data of the bodies of remote players
extern int128 ped_focus_rule_state;  // state of the ped focus rules
extern int online_players_int_2e9a84;
extern int online_players_int_2e9a88;
extern int int_2e9ae0;
extern uint8 online_players_data_2ea20c;
extern uint8 player_name_slots;  // name slots of online players
extern int online_update_counter;  // counter raised by the remote body update
extern uint8 online_players_data_2ea950;
extern int online_tag_text_size;  // float size value of the online player tag
extern int wanted_target_player_choice;  // player choice for wanted level, up to 50

// ---- Online Session ----
extern uint8 loc_104A8;
extern uint8 loc_11B04;
extern uint8 loc_120CD;
extern uint8 loc_14700;
extern uint8 loc_14780;
extern uint8 loc_15730;
extern uint8 loc_1573C;
extern uint8 loc_15744;
extern uint8 loc_15754;
extern uint8 loc_1A78C;
extern uint8 loc_1AC30;
extern uint8 loc_1AD28;
extern uint8 loc_20808;
extern uint8 loc_28804;
extern uint8 loc_2CFA0;
extern uint8 loc_2CFAC;
extern uint8 loc_2CFC5;
extern uint8 loc_38F98;
extern uint8 loc_39440;
extern uint8 loc_39F98;
extern uint8 loc_3BC42;
extern uint8 loc_424C0;
extern uint8 loc_424C2;
extern uint8 loc_426C0;
extern uint8 loc_426C8;
extern uint8 loc_436CC;
extern uint8 loc_46E38;
extern uint8 loc_48540;
extern uint8 loc_48830;
extern uint8 loc_48B30;
extern uint8 loc_48B38;
extern uint8 loc_48B40;
extern uint8 loc_4A138;
extern uint8 loc_51D00;
extern uint8 loc_58F01;
extern uint8 loc_58F08;
extern uint8 loc_58F68;
extern uint8 loc_59F70;
extern uint8 loc_5BF7A;
extern uint8 loc_5BF94;
extern uint8 loc_5BFB0;
extern uint8 loc_5BFB8;
extern uint8 loc_5BFC8;
extern uint8 loc_65BD0;
extern uint8 loc_67FCC;
extern uint8 loc_693CC;
extern uint8 loc_80BD4;
extern uint8 loc_81BD8;
extern uint8 loc_834E4;
extern uint8 loc_88DE8;
extern uint8 loc_88DF2;
extern uint8 loc_945E8;
extern uint8 loc_94FF6;
extern uint8 loc_95EF8;
extern uint8 loc_95EFC;
extern uint8 loc_95F20;
extern uint8 loc_963B1;
extern uint8 loc_96591;
extern uint8 loc_96593;
extern uint8 loc_96597;
extern uint8 loc_96778;
extern uint8 loc_971B8;
extern uint8 loc_971C4;
extern uint8 loc_A3348;
extern uint8 loc_A3550;
extern uint8 loc_A3588;
extern uint8 loc_A3E60;
extern uint8 loc_A3E68;
extern uint8 loc_A3EA5;
extern uint8 loc_A3F98;
extern uint8 loc_A3FB8;
extern uint8 loc_A3FC0;
extern uint8 loc_A3FE0;
extern uint8 loc_A4008;
extern uint8 loc_A4024;
extern uint8 loc_A402C;
extern uint8 loc_A4034;
extern uint8 loc_A4048;
extern uint8 loc_A4050;
extern uint8 loc_A4058;
extern uint8 loc_A405C;
extern uint8 loc_A4068;
extern uint8 loc_A407C;
extern uint8 loc_A4094;
extern char online_session_data_240450[4];
extern int128 block_240b70;
extern int128 block_241060;
extern int128 pictures_block_241070;
extern uint64 online_session_data_2411f0[2];
extern int128 block_241290;
extern uint8 data_241380;
extern double online_session_data_241620[2];
extern uint32 data_241b10[4];
extern double online_session_data_241bd0[2];
extern int128 online_session_block_242000;
extern int128 block_2424f0;
extern float online_session_data_2428c0[2];
extern float online_session_data_242958[2];
extern uint8 online_session_data_2429f0;
extern float online_session_data_2429f8[2];
extern uint8 online_session_data_242eb8;
extern float online_session_data_243120[2];
extern float online_session_data_2433e8[2];
extern uint8 online_session_data_244020;
extern uint8 online_session_data_2443b0;
extern float online_session_data_244770[2];
extern float online_session_data_244778[2];
extern float online_session_data_244858[2];
extern Vec256 online_session_block_244ba0;
extern char aTxtN[8];
extern char * aCarsCarry;
extern char aLaunchEverythi[31];
extern char * aNotify;
extern char * aVehfx;
extern char * aRvGameFunction;
extern char * aRvRadioRequest_1;
extern char * aRvRadioRequest;
extern char * aRvPropsDHasXOn;
extern char * aRvLocalOutfitD;
extern char * aFightWeRunInto;
extern char * aUnshadow;
extern char * aSKilledYou;
extern char * aRvHornDOnTheCo;
extern char * aRvHornDOfOursA;
extern char aComeToMeTimedO[22];
extern char * aConnectionToTh;
extern char * aRvRadioXDMsToD;
extern char * aAmbient;
extern char * aJolt;
extern char aSAndSLeft[15];
extern char * aSSAndSMoreLeft;
extern char * aCarsLeft;
extern char * aNpcCombat;
extern char * aCarsParts;
extern char * aCarParts;
extern char * aCarsHits;
extern char * aFlights;
extern char aOiActionDOnDOf[34];
extern char * aAmbDress;
extern char aRvRulesSession[45];
extern char * aFlightsTheirs;
extern char * aClearCars;
extern char * aOwnCars;
extern char * aRvAreaXXDoXAft;
extern char * aCarsLamps;
extern char * aCarLamps;
extern char * aAmbCaps;
extern char * aArms;
extern char * aWrecks;
extern char * aRvPlateSWritte;
extern char * aRvLookSentDIte;
extern char * aRvSyncTickBack;
extern char * aRules;
extern char aFavoriteVehicl[18];
extern char * aAdoptCopies;
extern char * aDropCopies;
extern char * aTrafficCopies;
extern char aGoreOnDeadBodi[20];
extern char * aRecords;
extern char * aAmbPeds;
extern char * aRvRadioXToDSSo;
extern char * aRvAmbientCapsS;
extern char * aYouKilledS;
extern char * aSilent10S;
extern char aInTheAir_0[11];
extern char aHoldThePickedW[24];
extern char * aMember;
extern char * aAfterClear;
extern char * aOurCar;
extern char * aRvTheCarDLeftH;
extern char * aRvACopyOfOurCa;
extern char * aRvDBlewUpOurCa;
extern char aRadioSOwnRadio[23];
extern char * aRespawn;
extern char * aYouLeftTheSess;
extern char * aCouldNotJoinTh;
extern char * aOutOfTheSessio;
extern char * aYouJoinedTheSe;
extern char * aYouJoinedAPubl;
extern char * aYouCreatedASes;
extern char * aClientVersion;
extern char * aServerVersion;
extern char * aSAndSTurnedPvp;
extern char * aCarlyRaeJepsen;
extern char * aAmbScan;
extern char * aProtocol;
extern char * aLocal;
extern char aTuningLook[14];
extern char aSyncWithConsol[24];
extern char * aRvRulesGoalCon;
extern char * aParkedTick;
extern char * aUi;
extern char * aPublish;
extern char * aTrafficDrive;
extern char * aAmbRogue;
extern char * aCarState;
extern char * aPropsLate;
extern char * aAirLate;
extern char * aProjLate;
extern char * aVehLate;
extern char * aNopause;
extern char * aRvHelperSTheSe;
extern char * aScare;
extern char * aWelcome;
extern char * aRvPropsXNeverC;
extern char * aServerNotReach;
extern char * aAmbMake;
extern char * aDiscord;
extern char * aSessionEnd;
extern char aNeverWanted[13];
extern char * aSecured;
extern char * aConnectionRest;
extern char aSAndSJoined[17];
extern char * aSSAndSMoreJoin;
extern char * aVerified;
extern char * aSDied;
extern char * aRvVehfxDSteerD;
extern char * aRvLookOfXRound;
extern char * aBoomDSBlastCos;
extern char * aRvShotsSentDFl;
extern char * aRvRespawnWhere;
extern char * aRvRadioRequest_0;
extern char * aYou_0;
extern char * aPublicAndPriva;
extern char * aSyncedByVi2get;
extern char aNotAvailableIn[27];
extern char * aCreatingYourSe;
extern char * aUpTo32PlayersP;
extern char * aJoiningPrivate;
extern char * aCouldNotCreate_0;
extern char * aJoiningPublicS;
extern char * aCouldNotJoin;
extern char * aYouReIn;
extern char * aOnlineMultipla;
extern char * aSessionId;
extern char * aCarsWeaponsAnd;
extern char * aFf9c9c;
extern char aFontColorFffff[25];
extern char * aB9adb4;
extern char * aF5cdc3;
extern char * aBackTo10;
extern char * aReceivingThePl;
extern char * aReservingAPlay;
extern char * aExchangingKeys;
extern char * aCheckingBans;
extern char * aLoadingProfile;
extern char * aLoadingPlayerP;
extern char * aLoadingOutfits;
extern char * aReachingServer;
extern char * aSyncingTimeAnd;
extern char * aCheckingDiscor;
extern char * aEncryptingTheC;
extern char * aCheckingVerifi;
extern char * aCreatingTheSes;
extern char * aOpeningTheSess;
extern char * aLookingForASes;
extern char * aCheckingClient;
extern char * aSigningIn;
extern char * aNegotiatingPro;
extern char * aStreamingTheWo;
extern char * aRvRulesSwitchB;
extern char * aRvRulesSwitchR;
extern char * aRvRulesMenuOnT;
extern char * aRvDSOwnCarDXDP;
extern char * aRvOurOwnCarXSt;
extern char * aRvLookOfXDoneD;
extern char * aNotASongOfThis;
extern char * a0Following;
extern char * aRvRulesDSwitch;
extern char * aRvACopyOfXShow;
extern char * aRvWantedCapOff;
extern char * aRvWantedCapOnP;
extern char * aRvJoinedAsDEpo;
extern char * aRvVehfxOurCarS;
extern char * aRvSessionOverD;
extern char * aPublic;
extern char * online_session_text_2656fa;
extern uint8 online_session_data_272960;
extern uint8 online_session_data_2729a0;
extern uint8 online_session_data_272a58;
extern uint8 online_session_data_272e78;
extern uint64 online_session_data_272e82;
extern int * data_273024;
extern uint8 online_session_data_27307c[20];
extern uint8 online_session_data_2c4a90;
extern uint8 online_session_data_2c4ac0;
extern uint8 online_session_data_2c4ae0;
extern uint8 online_session_data_2c4be0;
extern uint8 online_session_data_2c4bf0;
extern uint8 online_session_data_2c4c14[8];
extern int online_session_data_2c73a8[4];
extern int online_session_data_2c73b8[5];
extern int borrowed_vehicle_budget;  // budget passed to the borrowed vehicle update
extern uint8 * online_session_pointer_2cbd98;
extern uint8 online_screen_root_clip;  // flash root of the online session screen
extern int online_session_int_2cbdc0;
extern uint8 * online_session_pointer_2cbf30;
extern uint8 online_screen_list_clip;  // flash container for session screen pictures
extern int online_session_int_2cbf58;
extern int session_screen_parallax[14];  // state and positions of the parallax pictures
extern int online_session_int_2ce8b8;
extern int online_session_int_2ced14;
extern int online_session_int_2ced18;
extern int online_session_int_2ced1c;
extern int online_session_int_2ced20;
extern int online_session_int_2ced24;
extern int online_session_int_2ced28;
extern int online_session_int_2ced34;
extern int online_session_int_2ced38;
extern int online_session_int_2ced44;
extern int online_session_int_2ced48;
extern int online_session_int_2ced4c;
extern int online_peak_value;  // highest value noted by the online tick
extern int online_session_int_2ced54;
extern int online_session_int_2ced58;
extern int online_session_int_2ced5c;
extern int online_session_int_2ced60;
extern int online_session_int_2ced64;
extern int online_session_int_2ced68;
extern int online_session_int_2ced6c;
extern int online_session_int_2ced70;
extern int online_session_int_2ced74;
extern int64 online_current_step_name;  // text naming the online step now running
extern int online_session_int_2ced84;
extern int online_session_int_2ced88;
extern int online_session_int_2cee04;
extern int online_session_int_2cee08;
extern int online_session_int_2cee10;
extern int online_session_int_2cee14;
extern int online_session_int_2cee18;
extern int online_session_int_2cee1c;
extern int online_session_int_2cee20;
extern int online_session_int_2cee24;
extern int online_session_int_2cee28;
extern int online_session_int_2cee34;
extern int online_session_int_2cee48;
extern int online_session_int_2cee58;
extern int online_session_int_2cee74;
extern int online_session_int_2cee80;
extern int online_session_int_2cee84;
extern int online_session_int_2cee8c;
extern int online_session_int_2cee90;
extern int online_session_int_2ceea0;
extern int online_session_int_2ceea4;
extern int online_session_int_2ceea8;
extern int online_session_int_2ceeac;
extern int online_session_int_2ceeb0;
extern int online_session_int_2ceeb4;
extern int online_session_int_2ceeb8;
extern int online_session_int_2ceebc;
extern int online_session_int_2ceec0;
extern int online_session_int_2ceec4;
extern int online_session_int_2ceec8;
extern int online_session_int_2ceecc;
extern int online_session_int_2ceed0;
extern int online_session_int_2ceed4;
extern int online_session_int_2ceee4;
extern int online_shared_packet[];  // data block marked with a magic value for sharing
extern int online_packet_sequence;  // sequence word raised around packet writes
extern int online_session_int_2ceef0;
extern int online_session_int_2ceef4;
extern uint8 online_session_data_2ceef8;
extern char online_session_byte_2cef98;
extern int16 online_session_short_2cef99;
extern int64 online_pose_callback;  // function run by the pose update for online play
extern int64 game_world_state;  // game state block with status bytes
extern int int_2d39c0;
extern int64 world_copy_table;  // table of entity copies of remote worlds
extern uint8 online_session_data_2d4490;
extern uint8 online_session_data_2d56d8;
extern int online_session_int_2d7ed8;
extern int online_session_sequence;  // odd number kept from the session data
extern int online_last_receive_time;  // time value checked against a 250 gap
extern int online_session_int_2d7ee4;
extern int128 block_2e0cb0;
extern int int_2e0cd0;
extern int int_2e0cd4;
extern int int_2e0cd8;
extern int int_2e0cdc;
extern int64 shared_helper_state;  // shared data block used by helper requests
extern int single_session_check_state;  // cached state of the single session check
extern int64 online_shared_props;  // shared values of online props
extern int online_props_update_frame;  // frame of the last shared prop update
extern int64 session_time_latest;  // latest session time value in microseconds
extern int64 session_time_base;  // second session time value used with it
extern int online_clock_tick;  // session time divided into ticks
extern int64 online_session_data;  // main data block of the online session
extern int is_online_player_ready;  // value of the online tick read by main tick
extern int64 player_slot_ready_callback;  // callback that tells if a player slot is ready
extern int64 online_part_cache;  // cache of part bit indices
extern int64 online_effect_callback;  // pointer the particle update reads from online
extern int64 motion_capture_callback;  // callback that captures the ped motion state
extern int64 remote_body_callback;  // callback that applies a remote player body
extern int64 remote_aim_callback;  // callback that gets a remote player aim
extern int64 interpolated_pose_callback;  // callback that applies an interpolated pose
extern int64 remote_driver_check_callback;  // callback telling if a car is driven remotely
extern int64 remote_move_callback;  // callback that applies remote move parameters
extern int64 online_session_long_2e6390;
extern int64 long_2e6398;
extern int64 remove_objects_callback;  // callback that removes objects of an entity
extern int64 record_acked_callback;  // callback telling if an entity record is acked
extern int64 online_receive_state;  // large state block of incoming online data
extern int64 player_link_state;  // state block of the player links
extern Vec256 incoming_message_header;  // header of the current online message
extern Vec256 previous_message_header;  // header of the earlier online message
extern Vec256 message_fragment_state;  // state for joining message parts
extern Vec256 online_session_block_2e6440;
extern Vec256 online_session_block_2e6460;
extern Vec256 online_session_block_2e6480;
extern Vec256 online_session_block_2e64a0;
extern Vec256 online_session_block_2e64c0;
extern uint8 abandoned_entity_list;  // handles of abandoned online entities
extern int int_2e7ce8;
extern int64 online_control_state;  // control data block of online play
extern int64 online_message_queue;  // queue of online messages
extern int64 online_reassembly_buffer;  // buffer for joining received data
extern int64 online_session_long_2e7da0;
extern int64 remote_interpolation_data;  // data used to interpolate remote players
extern int64 hold_window_state;  // timing state of a held input window
extern uint8 player_relay_records[1408];  // relay records of players, 44 bytes each
extern int online_session_int_2e8e48;
extern int online_session_int_2e8e4c;
extern int online_session_int_2e8e50;
extern char online_session_byte_2e8e54;
extern int16 online_session_short_2e8e55;
extern char online_session_byte_2e8e57;
extern int remote_radio_station_id;  // station id received from another player
extern int online_session_int_2e8e5c;
extern int online_session_int_2e8e60;
extern int16 online_session_byte_2e8e64;
extern char online_session_byte_2e8e67;
extern int online_session_int_2e8e68;
extern int online_session_int_2e8e6c;
extern char online_session_byte_2e8e74;
extern char online_session_byte_2e8e75;
extern char online_session_byte_2e8e76;
extern int online_session_int_2e8e78;
extern int online_session_int_2e8e7c;
extern int online_session_int_2e8e80;
extern int online_session_int_2e8e84;
extern int online_session_int_2e8e88;
extern int online_session_int_2e8e8c;
extern int online_session_int_2e8e90;
extern int64 list_shared_vehicles_callback;  // callback that lists shared vehicles
extern int64 list_shared_peds_callback;  // callback that lists shared ped ids
extern int64 release_copies_callback;  // callback that releases copies of an entity
extern uint64 car_copy_table[320];  // table of car copies with borrowed flags
extern int online_session_int_2e99a0;
extern uint8 remote_combat_records[192];  // combat records of remote players, 24 bytes each
extern char online_session_byte_2e9a80;
extern char online_session_byte_2e9a81;
extern char online_session_byte_2e9a82;
extern int online_session_int_2e9a8c;
extern int online_session_int_2e9a90;
extern int online_session_int_2e9a94;
extern int online_session_int_2e9a98;
extern int received_entry_count;  // number of entries gathered, up to 16
extern int online_session_int_2e9ae4;
extern char online_session_byte_2e9ae8;
extern char online_session_byte_2e9ae9;
extern char online_session_byte_2e9aea;
extern int16 online_session_short_2e9aeb;
extern int online_session_int_2e9af0;
extern int online_session_int_2e9af4;
extern int online_session_int_2e9af8;
extern int online_last_send_time;  // time of the last send, 10 seconds apart
extern int64 online_session_long_2e9b00;
extern int online_session_int_2e9b08;
extern int online_session_int_2e9b0c;
extern int64 online_session_long_2e9b10;
extern int online_session_int_2e9b18;
extern int16 * received_packet_header;  // header word of the received packet
extern char received_packet_type;  // type byte of the received packet
extern int received_packet_sequence;  // number read from the received packet
extern char online_session_byte_2e9b27;
extern int128 received_packet_payload;  // payload copied from the received packet
extern int64 received_flag_bits;  // flag bits applied to the sync data
extern int64 online_session_long_2e9b40;
extern int online_session_int_2e9b48;
extern int online_session_int_2e9b4c;
extern int16 online_feed_status;  // two status bytes of the online feed
extern char online_session_byte_2ea012;
extern char online_session_byte_2ea013;
extern char online_session_byte_2ea014;
extern char online_session_byte_2ea015;
extern char online_session_byte_2ea115;
extern int online_message_count;  // count kept with the online message state
extern int online_message_last_time;  // time of the last message, 3 seconds apart
extern int online_session_int_2ea220;
extern int online_session_int_2ea864;
extern char byte_2ea86c;
extern int int_2ea870;
extern int int_2ea874;
extern int int_2ea878;
extern int int_2ea87c;
extern int online_session_int_2ea880;
extern int online_session_int_2ea884;
extern int online_session_int_2ea888;
extern int online_session_int_2ea88c;
extern int online_session_int_2ea890;
extern int online_session_int_2ea894;
extern int64 marked_online_entity;  // entity currently marked for online
extern int online_session_int_2ea8a8;
extern int online_session_int_2ea8ac;
extern int16 online_session_short_2ea8b0;
extern int128 first_online_vector;  // vector value kept by the session update
extern int128 second_online_vector;  // second vector value kept by the session update
extern int64 online_session_long_2ea8e0;
extern int64 online_session_long_2ea8e8;
extern int is_marked_entity_fresh;  // set while the mark is younger than 7 seconds
extern Vec256 incoming_message_queue;  // queue of incoming messages
extern Vec256 online_session_block_2ea918;
extern uint8 data_2ea938;
extern char sent_state_history[];  // history buffer of sent player states
extern char sent_state_history_count;  // number of free or used history entries
extern uint8 online_session_data_2eabbc;
extern char * sent_pose_history;  // history of pose values with tags
extern char online_session_byte_2eb081;
extern char online_session_byte_2eb082;
extern char online_session_byte_2eb083;
extern int online_session_int_2eb260;
extern int int_2eb264;
extern int64 online_session_long_2eb2d0;
extern uint8 data_2eb2f0;
extern int online_session_int_2eb3b0;
extern int64 long_2eb718;
extern int is_radio_station_list_needed;  // state that makes radio station data load
extern int previous_station_track_hash;  // earlier value of the station track
extern int received_radio_track_index;  // track value received from online
extern int received_radio_track_offset;  // play offset received from online
extern int online_session_int_2eba48;
extern int int_2eba4c;
extern int64 session_screen_intro_progress;  // double animation value of the session screen
extern int online_session_int_312568;
extern int64 online_session_long_312570;
extern int online_session_int_312578;
extern int online_session_int_31257c;
extern int session_screen_frame_count;  // frame counter of the session screen
extern int online_session_int_312584;
extern int online_session_int_312588;
extern int online_session_int_31258c;
extern int online_session_int_312590;
extern int online_session_int_312594;
extern int online_session_int_312598;
extern int online_session_int_31259c;
extern int64 session_screen_outro_progress;  // second double animation value of the screen
extern int online_session_int_3125a8;
extern int online_session_int_3125ac;
extern int online_session_int_3125b0;
extern uint8 session_screen_objects;  // flash values of session screen sprites
extern uint8 online_session_data_3125f0;
extern uint8 session_screen_root_sprite;  // sprite other session layers are added to
extern uint8 online_session_data_312650;
extern uint8 online_session_data_312680;
extern uint8 online_session_data_3126b0;
extern uint8 online_session_data_3127d0;
extern uint8 online_session_data_312800;
extern uint8 online_session_data_312830;
extern uint8 online_session_data_312860;
extern uint8 online_session_data_3128c0;
extern uint8 online_session_data_3128f0;
extern uint8 online_session_data_312920;
extern uint8 online_session_data_312950;
extern uint8 online_session_data_312980;
extern uint8 online_session_data_3129b0;
extern uint8 online_session_data_3129e0;
extern uint8 online_session_data_312a40;
extern uint8 online_session_data_312bf0;
extern uint8 online_session_data_312c20;
extern uint8 online_session_data_312da0;
extern uint8 online_session_data_312dd0;
extern uint8 online_session_data_312e00;
extern uint8 online_session_data_312e30;
extern uint8 online_session_data_312e60;
extern uint8 online_session_data_312e90;
extern uint8 online_session_data_312ec0;
extern uint8 online_session_data_312ef0;
extern uint8 online_session_data_312f20;
extern uint8 online_session_data_312f50;
extern uint8 online_session_data_3136d0;
extern uint8 online_session_data_313760;
extern uint8 online_session_data_313970;
extern uint8 online_session_data_3139a0;
extern uint8 online_session_data_3139d0;
extern int online_session_int_3139e8;
extern uint8 session_screen_particles;  // floats of animated particles, start randomized
extern uint8 online_session_data_315818;
extern Vec256 online_session_block_315c60;
extern uint8 online_session_data_315c8c;
extern uint8 * session_profile_image_url;  // image URL text of a profile picture
extern uint8 session_screen_pictures;  // flash values of session screen pictures
extern uint8 online_session_data_316080;
extern uint8 online_session_data_3160b0;
extern uint8 online_session_data_3160e0;
extern uint8 online_session_data_3161a0;
extern uint8 online_session_data_3161d0;
extern uint8 online_session_data_316200;
extern uint8 online_session_data_316230;
extern uint8 online_session_data_316260;
extern uint8 online_session_data_316290;
extern uint8 online_session_data_3162c0;
extern uint8 online_session_data_3162f0;
extern uint8 online_session_data_316320;
extern uint8 online_session_data_316350;
extern uint8 online_session_data_316380;
extern uint8 online_session_data_3163b0;
extern uint8 online_session_data_3163e0;
extern uint8 online_session_data_316500;
extern uint8 online_session_data_316530;
extern uint8 online_session_data_316560;
extern uint8 online_session_data_316590;
extern uint8 online_session_data_3165c0;
extern uint8 online_session_data_3165f0;
extern uint8 online_session_data_3168f0;
extern uint8 online_session_data_316920;
extern uint128 online_account_info;  // copied account data shown in the menu
extern uint8 data_31c5a0;
extern int64 online_session_long_31c5af;

// ---- Online Vehicles ----
extern uint8 loc_39374;
extern uint8 loc_3C0D0;
extern uint8 loc_3C598;
extern uint8 loc_94DEA;
extern uint8 loc_A408C;
extern uint32 online_vehicles_data_2423d0[4];
extern uint32 online_vehicles_data_243290[2];
extern float online_vehicles_data_2434e0[2];
extern float online_vehicles_data_243700[2];
extern float online_vehicles_data_2437f8[2];
extern char * aCarsMatrix;
extern char * aVehLightsUFrom;
extern char * aCarsSpeeds;
extern char * aRvCopyBlewUpWi;
extern char * aRvCarXRefusedD;
extern char * aRvCarOfDDelete;
extern char * aRvCarForDMadeX;
extern char * aRvCopyXTakenOv;
extern char * aRvOurCarXIsDSN;
extern uint32 online_vehicles_data_2727a0[16];
extern uint8 online_vehicles_data_2727e2;
extern uint32 online_vehicles_data_272870[60];
extern int data_273018[3];
extern uint32 online_vehicles_data_273030[8];
extern int online_vehicles_int_2ca918;
extern int online_vehicles_int_2cedd0;
extern int online_vehicles_int_2cedd4;
extern int online_vehicles_int_2cedd8;
extern int online_vehicles_int_2cede4;
extern int online_vehicles_int_2cede8;
extern int online_vehicles_int_2cedec;
extern int online_vehicles_int_2cedf0;
extern int online_vehicles_int_2cedf4;
extern int online_vehicles_int_2cee00;
extern int online_vehicles_int_2cee0c;
extern int online_vehicles_int_2cee2c;
extern int online_vehicles_int_2cee30;
extern int online_vehicles_int_2cee38;
extern int online_vehicles_int_2cee3c;
extern int online_vehicles_int_2cee40;
extern int online_vehicles_int_2cee44;
extern int online_vehicles_int_2cee4c;
extern int online_vehicles_int_2cee50;
extern int online_vehicles_int_2cee54;
extern int online_vehicles_int_2cee5c;
extern int online_vehicles_int_2cee60;
extern int online_vehicles_int_2cee64;
extern int online_vehicles_int_2cee68;
extern int online_vehicles_int_2cee6c;
extern int online_vehicles_int_2cee70;
extern int online_vehicles_int_2cee78;
extern int online_vehicles_int_2cee7c;
extern int online_vehicles_int_2cee88;
extern int online_vehicles_int_2ceed8;
extern int online_vehicles_int_2ceedc;
extern int online_vehicles_int_2ceee0;
extern int64 synced_vehicle_table;  // table of vehicles synced online
extern uint8 remote_entity_slots;  // slots of entities of remote players
extern uint8 online_vehicles_data_2d49b8;
extern Vec256 remote_vehicle_sync_state;  // state block of the remote vehicle copies
extern int64 online_part_tables;  // keyed tables of the online session
extern uint8 online_vehicles_data_2e64e8;
extern char remote_car_records[2816];  // drive state records of remote cars
extern Vec256 online_vehicles_block_2eaaa0;
extern Vec256 online_vehicles_block_2eaac0;
extern Vec256 online_vehicles_block_2eaae0;
extern Vec256 online_vehicles_block_2eab00;
extern Vec256 online_vehicles_block_2eab20;
extern uint8 data_2eab40;
extern Vec256 online_vehicles_block_2eab50;
extern Vec256 online_vehicles_block_2eab70;
extern Vec256 online_vehicles_block_2eab90;
extern int vehicle_query_result;  // result value of a vehicle query
extern Vec256 online_vehicles_block_2eb720;
extern Vec256 online_vehicles_block_2eb740;
extern Vec256 online_vehicles_block_2eb760;
extern Vec256 online_vehicles_block_2eb780;
extern Vec256 online_vehicles_block_2eb7a0;
extern uint8 data_2eb7c0;
extern Vec256 online_vehicles_block_2eb7d0;
extern Vec256 online_vehicles_block_2eb7f0;
extern Vec256 online_vehicles_block_2eb810;
extern int online_vehicles_int_2eb830;
extern uint32 online_vehicles_data_2eba10[3];

// ---- Outfit Files ----
extern char * aOutfitsSlotDDI;
extern char * aNoPresetsSaved;
extern char * aPacksBlockDInU;
extern char * aOutfitsPresets;
extern char * aItemLoadAppear;
extern char * aPacksNoPacksBi;
extern uint16 data_26bca0[96];
extern int64 outfit_pack_buffer;  // loaded outfit pack file in memory
extern int outfit_pack_magic;  // first word of the pack header, compared to a magic value
extern int outfit_pack_block_count;  // number of blocks listed in the pack header
extern int outfit_pack_total_size;  // total size stated by the pack header
extern int outfit_pack_checksum_value;  // expected value from the pack header, compared while loading
extern int outfit_pack_request_frame;  // frame at which the pack request was started
extern int outfit_files_int_2c9a08;
extern int outfit_pack_next_offset;  // running byte offset of the pack block being read
extern int outfit_pack_error_code;  // error state of the pack loading, cleared to 0
extern int outfit_pack_block_index;  // number of the pack block being loaded
extern int int_2c9aac;
extern int int_2d3a90;
extern int data_file_error_code;  // error of the data file loading
extern uint8 outfit_files_data_2de9e0;
extern int64 outfit_config_data;  // outfit configuration that is saved to file
extern int outfit_files_int_2e21c0;
extern uint8 outfit_files_data_2e2680;

// ---- Outfits ----
extern uint32 data_222860[252];
extern uint8 outfits_data_222d00;
extern uint8 outfits_data_223090;
extern uint8 outfits_data_2230f0;
extern uint8 outfits_data_223150;
extern uint32 outfits_data_243788[2];
extern uint32 data_2440e0[2];
extern Vec256 outfits_block_244b80;
extern uint64 outfits_data_244c80[4];
extern char * aSlotEmpty;
extern char * aUnknownItemCat;
extern char * aItDidNotFitEve;
extern char * aDressingAnyway;
extern char * aWdReqHXKeyXX;
extern char * aResetBodyDStep;
extern char * aWdbgAuditSlotO;
extern char * aWdbgAuditWornO;
extern char * aWdbgSnapXXCatX_0;
extern char * aWdbgXXCatX_0;
extern char * aWdbgSnapXXCatX;
extern char * aWdbgXXCatX;
extern char * aWdWearXVarXCat;
extern char * aReadyOutfitXSA;
extern char * aModelStateProt;
extern char * aBackToMyCharac;
extern char * aModelReqDIdxDM;
extern char * aSDressDStoredI;
extern char * aTheFaceDidNotS;
extern char * aGetOutOfTheVeh;
extern char aRvOutfitDLoade[45];
extern char * aPresetsFileFul;
extern char * aWornInAnotherV;
extern char * aTheGameSDefaul;
extern char * aXmlOutfitXVari;
extern char * aOutfitBaseNone;
extern char * aThisGuardIsAno;
extern char * aTheGameRefused_5;
extern char * aSoftSwapMenuRe;
extern char * aNothingToReset;
extern char * aNothingToUndoH;
extern char aFacePreset[12];
extern char * aNoPedToDress;
extern char * aMoreCharacters;
extern char * aWdbgRedressFro;
extern char * aCostumes;
extern char * aModelPedXSAfte;
extern char * aYouAlreadyWear;
extern char * aNoCompatibleCl;
extern char * aStripNearbyDOf;
extern char * aTheStoryHadWri;
extern char * aOutfitBaseXXIs;
extern char * aPresetCheckXXS;
extern char * aSoftSwapProtag;
extern char * aStoredLookSSHa;
extern char * aKeepWeaponsRow;
extern char * aSoftSwapRefuse;
extern char * aTheOutfitDidNo_1;
extern char * aTheModelDidNot_0;
extern char aMandyhaircolou[16];
extern char * aWdTryXOnDFrame;
extern char * aWdTryXOverTheL;
extern char * aWriteError;
extern char * aSoftSwapLuciaM_0;
extern char * aLuciaNotFoundC;
extern char * aSoftSwap;
extern char * aModelNotInTheG;
extern char aPiano[6];
extern char * aWhatIsWorn;
extern char * aThisModelAlrea;
extern char * aNoModelChangeI;
extern char aSSAndSMoreTurn[33];
extern char * aBusyTryAgain;
extern char aLoadoutRestore[27];
extern char * aNothingItCould;
extern char * aJasonNotFoundC;
extern char * aFavoritesAreFu;
extern char * aThisOutfitIsNo;
extern char * aPickASlotSaved;
extern char * aNoBodyguardOfT;
extern char * aNotAValidPedMo;
extern char * aTheLastGoodLoo;
extern char * aTheSecondLook;
extern char * aWdTryXOffOwnLo;
extern char * aWdUndoGroupDDO;
extern char * aTheGameRefused_6;
extern char * aTheModelChange;
extern char * aBusyAModelOrOu;
extern char * aDataLeonidaCon;
extern char * aThisPartCannot;
extern char * aDiff;
extern char * aStillIncomplet;
extern char * aNobodyToDressH;
extern char aChooseNone[12];
extern char * aThePedIsGone;
extern char * aAScriptHadChan;
extern char * aTheOutfitDidNo;
extern char aTheSame[9];
extern char * aBodyRenamedRes;
extern char * aNoFreeOutfitHa;
extern char * aModelUnavailab;
extern char * aTopKnotHairTie;
extern char * aPoLookXDOfDDre;
extern char * aWdbgRemoveXReq;
extern char * aPresetPrefetch;
extern char * aApplyRefused;
extern char * aOutfitTagsMalf;
extern char * aOnlyTheWomenWe;
extern char * aOnlyTheMenWere;
extern char * aItemLoadDHeldO;
extern char * aPresetCheckSlo;
extern char * aOutfitTagsMapD;
extern char * aNoPedWasStripp;
extern char * aStripNearbyDSt;
extern char aOutfitsReqDRef[83];
extern char * aNoPlayerPed;
extern char * aCouldNotCreate;
extern char * aTheOutfitCopyF;
extern char aSxEntryDOutfit_0[33];
extern char * aItemLoadSAfter;
extern char * aTheOutfitDidNo_0;
extern char * aLoaderUpdateNe;
extern char * aTheRestAndTheO;
extern char * aBodyShapeLookC;
extern char * aOutfitClothesC;
extern char * aSkinMatchDStat;
extern char * aWdAddXDroppedX;
extern char * aOutfitCaptureW;
extern char * aWdbgSnapStored;
extern char * aModelDetailXAf;
extern char * aOutfitRepairXX;
extern char * aSoftSwapLuciaM;
extern char * aThisModelAlrea_0;
extern char * aViPatchAlready;
extern char * aThisBodyIsViPa;
extern char * aFail;
extern char * aWdbgRedressReq;
extern char aPlayerBoxAlloc[25];
extern char * aLoadingOutfit;
extern char * aOutfitBaseDReq;
extern char * aWdbgAuditNoLoo;
extern char * aOutfitBaseHold;
extern char * aItemLoadDOfDIt;
extern char * aOutfitUnkitKit;
extern char * aOutfitsReqDSlo;
extern char * aModelStateKept;
extern char * aOutfitsSlotDMo;
extern char * aAlreadyOnSwitc;
extern char * aOutfitClothesN;
extern char aWdbgChangeDIte[23];
extern char * aWdbgRedressSDF;
extern char * aStoredLookSSPu;
extern char * aWdbgSnapSDNowD;
extern char * aTheOldLookCann;
extern char * aWdbgAuditSkipp;
extern char * aOffEarlierSwap;
extern char * aSoftSwapUndoDV;
extern char * aLookNotCommitt;
extern char * aWdbgAuditSDApp;
extern char * aStoredLookAWri;
extern char * aReadyOutfitXPi;
extern char * aSoftSwapPlayer;
extern char * aWdbgRemoveXFai;
extern char * aLookCommitDrop;
extern char * aOutfitTagsDMap;
extern char * aReplacesLucia;
extern char * aChangeModelFir;
extern char * aOutfitsSlotDNa;
extern char * aOutfit;
extern char * aVariant;
extern char * aItem;
extern char * aOffViPatch;
extern char * text_2656ab;
extern uint32 outfits_data_268378[6];
extern uint32 outfits_data_268390[40];
extern uint32 * outfits_data_268460;
extern uint8 outfits_data_26866e;
extern uint32 * outfits_data_268780;
extern uint8 data_26bd60;
extern uint8 outfits_data_26c48c;
extern uint32 outfits_data_26c4a0[96];
extern char * aCaseLower;
extern char * aCaseEnd;
extern char outfits_text_26c640[2];
extern char aHair[5];
extern char aLucia_1[6];
extern uint8 data_281fd0[32];
extern uint8 data_281ff0[128];
extern int64 held_model_requests[];  // model being held and number of held requests
extern int is_stored_look_applied;  // set once the stored character look was put on
extern int outfits_int_2ca144;
extern int is_model_changer_camera_on;  // switch of the outfit changer preview camera
extern int int_2ca1f0;
extern int int_2ca1f4;
extern int outfits_int_2ca1fc;
extern int selected_outfit_slot;  // one based number of the chosen saved slot
extern int applied_outfit_slot_index;  // slot of the look applied, -1 for none
extern uint8 soft_swap_status_text;  // status text of the character soft swap
extern int soft_swap_status_size;  // capacity used when copying the status text
extern int outfits_int_2cd4c0;
extern int integrity_block_frame;  // frame from which actions are blocked, 0 if fine
extern int pending_character_swap_steps;  // countdown of a character swap, 0 when idle
extern int int_2ceb7c;
extern int outfit_change_retry_count;  // counter in the model changer, checked against 2
extern int outfits_int_2cec4c;
extern int game_blocking_state_flags;  // bit flags of game states that block features
extern int is_outfit_pose_enabled;  // switch for a pose while changing outfits
extern int preview_stage;  // stage of the clothing or model preview
extern int64 preview_request;  // requested preview item and its state
extern int128 preview_ped_handle;  // handle of the ped used for the preview
extern int64 preview_ped_model_hash;  // model hash of the preview ped
extern int64 preview_loading_item;  // item the preview is loading
extern int64 preview_shown_item;  // item value the preview last showed
extern int64 outfits_long_2d14e8;
extern int64 preview_asset_request;  // asset request of the preview
extern int outfits_int_2d14f8;
extern int outfits_int_2d1504;
extern int128 preview_model_request;  // model request used by the preview
extern int64 outfits_long_2d1518;
extern int preview_started_frame;  // frame noted to time out the preview after 900
extern int outfits_int_2d1524;
extern int128 outfits_block_2d1528;
extern int outfits_int_2d1538;
extern Vec256 next_preview_request;  // queued preview waiting to be taken over
extern Vec256 active_preview_state;  // data of the preview now running
extern int64 model_change_stage;  // stage of the running model change, 0 when idle
extern int outfits_int_2d1588;
extern int model_change_result;  // result marker of the model change, -1 on abort
extern int64 model_change_wait_state;  // wait state of model and outfit loading
extern int model_change_started_frame;  // frame the model change step began
extern int64 model_change_target_hash;  // model being changed to
extern int64 old_player_ped_to_delete;  // old player ped waiting to be deleted
extern int64 outfits_long_2d15b0;
extern int128 preloaded_model_request;  // request taken over for the new model
extern int128 outfits_block_2d15c8;
extern int64 outfit_change_busy_state;  // nonzero while an outfit change is running
extern int64 requested_model_hash;  // model asked for by the model change
extern int64 old_player_ped_handle;  // handle of the player ped before the change
extern int128 new_player_ped_handle;  // handle of the ped being taken over
extern int128 previous_player_ped_handle;  // handle of the earlier player ped
extern int128 target_player_ped_handle;  // handle of the ped that becomes the player
extern int64 target_ped_model_hash;  // model hash of the ped taken over
extern int64 player_saved_position;  // position kept while switching models
extern int soft_swap_stage;  // stage of the character soft swap, 0 when idle
extern int soft_swap_reload_stage;  // second stage value of the character swap
extern int soft_swap_wait_stage;  // third stage value of the character swap
extern int64 outfit_apply_stage;  // pending outfit action, 0 when idle
extern int64 outfit_request_countdown;  // steps left of an outfit request
extern uint32 data_2d1654;
extern int captured_outfit_header;  // first word of the captured appearance
extern int stored_look_check_frames;  // frame count up to 900 for reapplying the look
extern int64 ped_appearance_data;  // address of the appearance data of the ped
extern int128 captured_outfit_block;  // 16 bytes of the captured appearance
extern int128 outfit_target_ped_handle;  // handle of the ped the outfit is applied to
extern int64 kept_look_state;  // pending state of keeping the character look
extern char is_model_change_locked;  // set while a model change blocks a soft swap
extern int pending_character_choice;  // character choice from the menu waiting to run
extern int64 pending_outfit_item;  // outfit item requested and not yet done
extern int64 selected_preview_item;  // item the preview is still wanted for
extern int outfit_settle_until_frame;  // frame until which the outfit is left to settle
extern int menu_command_code;  // number of the pending menu command
extern int64 outfit_retry_schedule;  // retry count and frame of the next outfit try
extern int64 worn_items_source;  // value read to list the worn items
extern int64 outfits_long_2d16c0;
extern int64 outfits_long_2d16f0;
extern int outfits_int_2d17dc;
extern int outfits_int_2d18e4;
extern int64 outfits_long_2d18f8;
extern int64 outfits_long_2d1900;
extern int outfits_int_2d1910;
extern int outfits_int_2d1920;
extern int64 stored_look_object;  // object value noted by the stored look keeper
extern int128 new_model_request;  // model request of the running model change
extern int128 preloaded_model_list;  // list of preloaded model requests
extern int128 outfits_block_2de8e0;
extern int64 outfits_long_2de8f0;
extern Vec256 preview_outfit_request;  // outfit preview request now loading
extern int64 preview_request_serial_value;  // value noted from the preview change count
extern int128 preview_item_pair;  // previewed item and the next item waiting
extern int64 queued_preview_item;  // item queued as the next preview
extern int64 preview_applied_ped;  // ped the preview outfit was built for
extern int64 preview_outfit_data;  // outfit data copied for building the preview
extern int outfits_int_2de9a0;
extern int preview_built_variant;  // preview variant that was last built
extern int outfits_int_2de9b4;
extern int64 previewed_item_key;  // key of the item currently being previewed
extern int64 outfit_kit_count_pointer;  // points to the count of kits of the outfit being built
extern int dress_target_mode;  // who outfits are put on, 0 for the player
extern int preview_variant_wanted;  // preview variant currently wanted
extern int preview_variant_setting;  // preview variant setting shown in the menu
extern int has_preview_variants;  // whether the previewed item type offers variants
extern int saved_body_slot;  // slot whose saved body values are applied
extern int is_redress_pending;  // set while a ped is being dressed again
extern int redress_item_id;  // item removed for the redress
extern int redress_wait_frames;  // frames waited for the redress, up to 300
extern int128 redress_item_record;  // 16 byte record of the removed item
extern int128 redress_ped_handle;  // handle of the ped being dressed again
extern int applied_swap_models[];  // model value applied per swap slot
extern uint8 outfit_load_item_flags[256];  // per item bytes while loading outfit items
extern Vec256 outfits_block_2df9e0;
extern Vec256 outfits_block_2dfa00;
extern Vec256 outfits_block_2dfa20;
extern Vec256 outfits_block_2dfa40;
extern Vec256 outfits_block_2dfa60;
extern Vec256 outfits_block_2dfa80;
extern Vec256 outfits_block_2dfaa0;
extern Vec256 outfits_block_2dfac0;
extern int outfits_int_2dfae0;
extern int outfits_int_2dfae4;
extern int64 outfit_load_work_area;  // working memory for loading outfit items
extern int64 outfit_item_data_base;  // base address of item data while loading
extern int64 outfit_item_record_list;  // list of item records being loaded
extern int64 long_2dfb00;
extern int64 outfit_asset_need_header;  // data used to collect needed item assets
extern int64 outfit_asset_need_list;  // list of assets the items need
extern int64 long_2dfb18;
extern uint8 item_variant_choices[256];  // chosen variant byte per item
extern uint8 data_2dfc20;
extern int64 appearance_pack_table;  // table of appearance packs
extern int64 item_info_records;  // clothing item records, 20 bytes each
extern int64 ready_outfit_data;  // data of ready made outfits
extern int pending_ready_outfit_index;  // ready outfit to apply, -7 for none
extern int64 captured_outfit_buffer;  // buffer holding the outfit to apply
extern int64 outfit_preset_records;  // saved outfit presets, 2056 bytes each
extern int has_outfit_config_changed;  // set when saved data needs writing
extern int64 worn_item_buffer;  // buffer filled with worn items
extern int64 outfit_removed_kit_list;  // list of kits to remove from the outfit
extern int64 outfit_work_buffer;  // working buffer for capturing and applying outfits
extern uint32 body_item_pairs[78];  // collected body item pairs
extern int body_item_count;  // number of collected body items
extern int64 outfit_base_records;  // held outfit bases, 160 bytes each
extern Vec256 outfit_base_slots[];  // stored base outfit records per slot
extern Vec256 outfits_block_2dfeb0;
extern Vec256 outfits_block_2dfed0;
extern Vec256 outfits_block_2dfef0;
extern Vec256 outfits_block_2dff10;
extern Vec256 outfits_block_2dff30;
extern int active_outfit_base_slot;  // which of the two base slots is in use
extern int64 outfit_base_load_frames;  // frames the two base slots were last kept
extern int64 outfit_base_slot_values;  // pair of values per base slot
extern uint8 outfits_data_2dff70;
extern uint16 random_outfit_choices[64];  // words collected while building a random outfit
extern int int_2e0010;
extern int last_look_change_frame;  // frame of the last look change
extern int is_look_reapply_allowed;  // switch taken from the last keep look call
extern int is_look_keeping_requested;  // state that asks to keep the character look
extern char outfits_byte_2e0f00;
extern int ped_takeover_until_frame;  // frame set 60 ahead when a ped is taken over
extern int pending_outfit_menu_action;  // outfit action picked in the menu
extern int64 long_2e0f10;
extern int64 outfits_long_2e0f20[7];
extern int64 outfits_long_2e0f58;
extern int64 outfits_long_2e0f90;
extern int outfit_capture_mode;  // mode of the model changer capture
extern int outfits_int_2e0fcc;
extern int128 outfits_block_2e0fd0;
extern int model_list_kind;  // kind of the model or outfit list open
extern int64 model_group_entries;  // entry list of the open model group
extern int model_group_entry_count;  // number of entries in the model group
extern int ready_outfit_list_id;  // which ready outfit list is open
extern int int_2e100c;
extern int item_index_build_state;  // state of building the item index, 0 when ready
extern int64 item_group_sizes;  // number of items per group
extern int64 item_group_start_offsets;  // start offset of each item group
extern int64 brand_group_sizes;  // number of items per second group
extern int64 sorted_item_indices;  // item indices sorted for listing
extern int64 brand_group_start_offsets;  // start offset of each second group
extern uint32 category_first_values[3];  // per category value of the item index
extern uint32 category_name_offsets[3];  // per category start into the sorted items
extern uint32 category_sorted_counts[3];  // per category count of sorted items
extern uint32 category_sorted_starts[3];  // per category start of the sorted items
extern int64 category_item_order;  // item order list per category
extern int64 category_model_counts;  // number of models per category
extern int int_2e10f0;
extern int current_body_type;  // body type value used to filter models
extern int64 long_2e10f8;
extern int64 outfits_long_2e1100;
extern int64 outfits_long_2e1108;
extern int missing_required_item;  // item noted while checking required items
extern int outfits_int_2e1114;
extern char are_required_items_checked;  // result byte of the required item check
extern int128 changer_ped_handle;  // handle of the ped used by the model changer
extern int outfits_int_2e1130;
extern int outfits_int_2e1134;
extern int outfits_int_2e1138;
extern int chosen_entry_hash;  // hash of the currently chosen list entry
extern int outfits_int_2e1144;
extern int dress_bodyguard_number;  // bodyguard picked to dress, 0 for all
extern int64 peds_to_dress[];  // list of peds waiting to be dressed
extern int128 outfits_block_2e1158;
extern int128 dress_queue_position;  // count and position of the dressing queue
extern int64 dress_queue_progress;  // progress state of dressing peds
extern int int_2e1490;
extern int64 pending_dress_item;  // item from the menu to put on peds
extern int look_record_next_slot;  // counter picking the next look record slot
extern char has_preset_slot_pairs;  // set once preset slot pairs were written
extern int64 last_look_record_key;  // key of the last look record
extern int outfits_int_2e14b0;
extern int outfits_int_2e14b4;
extern int64 dress_target_ped_handle;  // handle of the ped chosen for dressing
extern int outfits_int_2e14e4;
extern int outfits_int_2e14e8;
extern int outfit_retry_at_frame;  // frame at which an outfit step is retried
extern int64 worn_items_before;  // items the ped wore before the change
extern int64 worn_items_copy;  // copy of the worn item list
extern int worn_items_copy_count;  // number of items in the worn item copy
extern int64 worn_items_after;  // second item list compared with the first
extern int requested_item_hash;  // item being requested for the ped
extern int outfits_int_2e1514;
extern int64 requested_item_data;  // data address of the requested item
extern int128 requested_item_key;  // key of the requested item
extern int128 requested_item_ped;  // handle of the ped receiving the item
extern int chosen_variant_value;  // variant value picked in the menu
extern int64 long_2e1548;
extern int outfit_refresh_at_frame;  // frame set 10 ahead to refresh the outfit
extern int item_index_built_version;  // version the item list was built for
extern int item_index_version;  // raised when a page needs the index rebuilt
extern int item_name_string_used;  // bytes used in the item name strings
extern int64 item_name_offsets;  // name offset per item
extern uint32 name_sort_bucket_starts[2];  // start per bucket while sorting names
extern int outfits_int_2e1570;
extern uint32 name_sort_bucket_counts[2];  // count per bucket while sorting names
extern int outfits_int_2e157c;
extern int64 long_2e1580;
extern uint32 data_2e1588[4];
extern int64 item_name_strings;  // memory holding the item name strings
extern int64 item_group_fill_counts;  // per group counts written while building
extern int64 brand_group_name_ids;  // name id per second item group
extern int64 category_count_work_buffer;  // per category counts while indexing
extern int int_2e15b8;
extern int pending_name_request_count;  // number of item names requested, up to 32
extern uint32 pending_name_requests[32];  // items whose names are requested
extern int is_item_name_incomplete;  // set when building an item name hit a case
extern int outfits_int_2e1644;
extern int64 item_name_cache;  // cached item names, 64 bytes each
extern int outfits_int_2e1650;
extern int64 listed_ped_model_hash;  // model hash the item list was built for
extern uint8 cleaned_item_text;  // buffer for the cleaned item text
extern int wardrobe_refresh_state;  // refresh marker of the wardrobe page
extern uint32 wardrobe_entry_offsets[48];  // data offset per wardrobe entry
extern uint32 wardrobe_entry_values[48];  // value per wardrobe entry used on activate
extern int64 recent_item_list;  // list of recently used items
extern int64 wardrobe_source_data;  // data read while building the wardrobe list
extern int64 long_2e1858;
extern int wardrobe_page_age;  // counter reset when the page is opened
extern int64 long_2e1868;
extern uint8 wardrobe_slot_values;  // value per wardrobe slot
extern uint32 outfits_data_2e1920[40];
extern int wardrobe_slot_counts[40];  // item count per wardrobe slot
extern int64 wardrobe_action_table;  // table of actions of wardrobe entries
extern Vec256 outfits_block_2e1a70;
extern Vec256 outfits_block_2e1a90;
extern Vec256 outfits_block_2e1ab0;
extern Vec256 outfits_block_2e1ad0;
extern int outfits_int_2e1b0c;
extern Vec256 wardrobe_work_vector;  // 32 bytes kept while building the list
extern int64 outfits_long_2e1b30;
extern int64 long_2e1b38;
extern int64 long_2e1b40;
extern int outfits_int_2e1b48;
extern char outfits_byte_2e1b4c;
extern int64 outfits_long_2e1b50;
extern int wardrobe_filter_setting;  // setting of the wardrobe list
extern int outfit_file_request;  // pending outfit file operation
extern int queued_outfit_file_request;  // outfit file action waiting to be sent
extern int128 block_2e2610;
extern int64 outfits_long_2e2620;
extern uint8 swap_slot_saved_models;  // saved value per character swap slot
extern int outfits_int_2e2630;
extern int64 nearby_ped_snapshot;  // snapshot data of nearby peds
extern int outfits_int_2e2644;
extern uint8 item_retry_records;  // 12 byte records with a count and frame
extern uint8 outfits_data_2e2658;
extern int64 saved_item_sets;  // saved item sets, 2044 bytes each
extern char outfits_byte_2e2670;
extern int int_2e2674;
extern int outfit_status_text_size;  // size used when copying outfit status text
extern uint8 outfits_data_2e26bf;
extern uint8 outfit_status_markup;  // escaped outfit name for the status text
extern uint8 outfits_data_2e26f4;
extern uint8 outfits_data_2e270c;
extern char outfits_byte_2e2868;
extern int128 outfits_long_2e2870;
extern int64 outfits_long_2e2880;
extern int outfits_int_2e2888;
extern int outfits_int_2e288c;
extern int64 outfit_missing_part_bits;  // bits of outfit parts still missing
extern int128 outfits_long_2e28a0;
extern int outfit_part_check_index;  // part checked next, one of eight
extern int outfits_int_2e28b4;
extern int outfits_int_2e2ab4;
extern int previous_outfit_protection;  // earlier value compared with the current state
extern int int_2e2ac4;
extern int outfits_int_2e2ac8;
extern int64 long_2e2ad0;
extern int outfits_int_2e2ad8;
extern int64 outfit_change_queue;  // queue indices of outfit changes of peds
extern int int_2e2b68;
extern int int_2e2b6c;
extern int is_outfit_restore_pending;  // restores previous look when outfit change ends
extern int128 outfit_changed_ped;  // ped handle whose look was changed

// ---- Peds ----
extern uint8 peds_pointer_224460;
extern uint8 peds_pointer_2244a0;
extern uint8 peds_pointer_224540;
extern char * peds_pointer_224ab0;
extern char * peds_pointer_224ae0;
extern int * peds_pointer_224ea0;
extern uint8 peds_data_23feec;
extern uint8 peds_data_2401c8[4];
extern int128 peds_block_240bb0;
extern int128 peds_block_240c50;
extern int128 peds_block_240e20;
extern int128 peds_block_241150;
extern int128 peds_block_241c90;
extern int128 peds_block_241cc0;
extern int128 peds_block_2420c0;
extern float peds_data_242688[2];
extern float peds_data_242998[2];
extern float peds_data_242a08[2];
extern float peds_data_242c88[2];
extern float peds_data_243390[2];
extern float peds_data_243790[2];
extern uint8 peds_data_243fc8;
extern float peds_data_244140[2];
extern uint8 peds_data_244510;
extern uint8 peds_data_2446e0;
extern Vec256 block_244a20;
extern Vec256 block_244ae0;
extern Vec256 block_244b40;
extern Vec256 peds_block_244b60;
extern Vec256 block_244d60;
extern Vec256 block_244d80;
extern Vec256 peds_block_244fa0;
extern Vec256 block_245120;
extern Vec256 peds_block_245160;
extern Vec256 peds_block_2451e0;
extern uint64 peds_data_2452e0[4];
extern Vec256 block_2453e0;
extern Vec256 peds_block_245480;
extern Vec256 peds_block_245520;
extern char * aGoToEntity;
extern char * aTheGameSKeyboa;
extern char * aCopy;
extern char * aNotCutForThisB;
extern char * aNoObjectsNearb;
extern char * aNoVehiclesNear;
extern char * aNoPedsNearby;
extern char * aNothingToClear;
extern char * aInvisibleHideD;
extern char * aPmWeaponXDrawn;
extern char * aGuardDEntityBl;
extern char * aGuardDCoordsBl;
extern char * aSppMadeXModelX;
extern char * aPoDOfDPedsGotM;
extern char * aPossessHoldRef;
extern char * aPossessReqDThe;
extern char * aWalkCopyTypeXS;
extern char * aWalkCopyPedXSe;
extern char * aNotPossibleRig;
extern char * aGuardDGoStraig;
extern char * aInView;
extern char * aTheWaypointIsT;
extern char * aTooCloseTheBla;
extern char * aSppModelXDropp;
extern char * aSelectOneLivin;
extern char * aSelectOneEligi;
extern char aWaypointOnNear[20];
extern char * aAnimalChargeDD;
extern char * aAnimalAttackNo;
extern char * aFromTheFront;
extern char * aThisModelHasNo;
extern char * aTaskDidNotMove;
extern char aGoStraight[12];
extern char * aViTheSpawnerRe;
extern char * aPmNearbyActDDR;
extern char * aAnimalAttackMo;
extern char aXOffset[9];
extern char * aAPlateIsStillB;
extern char * aNoPlateCouldBe;
extern char * aCombatTarget;
extern char * aGuardsXIsAFrie;
extern char * aUnhideDKeys;
extern char * aOiDroppedDCarr;
extern char * aMoreThan6APres;
extern char * aViReleasedDEmp;
extern char * aItWorkedOnNone;
extern char * aViNearbyActDDo;
extern char * aViActionDOnDOf;
extern char * aViPlateSOnDOfD;
extern char * aNoCompanions;
extern char * aAnimalChargeRe;
extern char * aAnimalAttackDi;
extern char * aNothingMatches;
extern char * aPmToggleDOffOn;
extern char * aGuardDSUsingS;
extern char * aViModelXS;
extern char * aAnimalKindMode;
extern char * aGuardsFollowSk;
extern char * aPossessReqDS;
extern char * aAnimalAttackXA;
extern char * a8S;
extern char * aMeteor;
extern char * aGuardDDMBehind;
extern char * aClipOver;
extern char * aNoBodyguardWit;
extern char aRiderFar[10];
extern char * aNothingSelecte;
extern char * aGoto;
extern char * aTargetDown;
extern char * aNoObjectTookTh;
extern char * aNoPedTookTheAc;
extern char * aCompanion;
extern char * aNobodyWithin;
extern char * aNobodyInViewWi;
extern char * aMoneyRain;
extern char * aPmKillXStateDA;
extern char * aNotAHuman;
extern char * aNoBodyguardsTo;
extern char * aAnimalClipsXXO;
extern char * aGuardDAfter1SC;
extern char * aAnimalChargeFr;
extern char * aSDM;
extern char * aPossessReqDNob;
extern char * aOiDNearbyObjec;
extern char * aViDNearbyVehic;
extern char * aPoDNearbyPedsO;
extern char * aNobodyDeadWith;
extern char * aTheGameSTaskPo;
extern char * aTaskPoolFull;
extern char * aAtAll;
extern char * aNoPedTookTheMo;
extern char * aNotAPedModel;
extern char aCircleToCancel[17];
extern char * aNotAnAnimal;
extern char * aWarpedByTheNav;
extern char * aBigHeadsOffDHe;
extern char aFpsModeUTheGam[43];
extern char aWoundsDOfDWere[33];
extern char * aAPedIsStillLoa;
extern char * aNearestInTheVi;
extern char * aNotPossibleOnY;
extern char * aZombieXLeftPoo;
extern char * aOurGuardClone;
extern char aHpSlotDTexture_0[25];
extern char * aChangingModels;
extern char * aPmActDOnMe;
extern char * aPlayerInVehicl;
extern char * aGuardDLeaveVeh;
extern char * aGuardDNoFreeSe;
extern char * aZombie;
extern char * aPlayerInside;
extern char * aNoGuard;
extern char * aNoNearbyTarget;
extern char * aFromBehind;
extern char * aZombieSweepDRe;
extern char * aViModelChanged;
extern char aRvDEntitiesOfT[42];
extern char * aNoPedSelected;
extern char * aSeated;
extern char * aThisPedCanTBeP;
extern char * aNoPedWasDresse;
extern char * aGuardsTargetXE;
extern char * aMissionPed;
extern char * aTheGameRefused_8;
extern char * aSelectPedsFirs;
extern char * aNoPedWasSpawne;
extern char * aNoCarCouldBeCh;
extern char * aPmCalmLawIncid;
extern char * aDisbanded;
extern char * aGuardDStuckDMO;
extern char aPlayerIsDead[15];
extern char * aZombieDXDelete;
extern char * aSppCreateRefus;
extern char * aGuardDGaveUpSe;
extern char * aGuardDPlacedIn;
extern char * aFunActDDoneDCh;
extern char * aPossessHoldLet;
extern char * aFunWhyTypeDPer;
extern char * aFunActDDInDMSe;
extern char * aGuardDFollowSD;
extern char * aAnimalPressXTo;
extern char * aAnimalCheckPed;
extern char * aFunVwhyNophysD;
extern char * aAnimalChargeGi;
extern char * aReviveXStateDD;
extern char * aGuardDEnterVeh;
extern char * aPmActionDRepla;
extern char * aViChangedDOfD;
extern char * aBigHeadsDPedsD;
extern char * aSuicideStateD;
extern char * aFunFireXOnFire;
extern char * aAnimalBiteAtFr;
extern char * aPmReviveXState;
extern char * aGuardsGivenWea;
extern char * aPoliceCalledIt;
extern char * aPoChangeModelX;
extern char * aAnimalPressXIg;
extern char * aSelectObjectsF;
extern char * aPlateText8Lett;
extern char * aViModelChangeS;
extern char * aPmCopsPedXSkip;
extern char * aPmDeleteXSkipp;
extern char * aSelectVehicles;
extern char * aPoInViewXDM;
extern char * aGuardsAttackXB;
extern char * aPmCopsCrimeXRe;
extern char * aPossessXReqD;
extern char * aPoMeTooOutfitR;
extern char * aCompanionsSDGr;
extern char * aPmActionDOnDOf;
extern char * aReviveNobodyDe;
extern char * aPoDOfDPedsDres;
extern char * aNukeAtDDDGroun;
extern char * aBodyguardModel;
extern char * aGuardDDeletedI;
extern char * aGuardModelNoMa;
extern char * aAnimalClipFram;
extern char * aPed;
extern char * aChaos;
extern char text_26ea10[2];
extern char peds_data_271448[6];
extern uint8 peds_data_27144e[13];
extern uint32 data_271470[8];
extern uint32 peds_data_271490[10];
extern uint8 peds_data_2714b8[8];
extern uint32 peds_data_2714c0[3];
extern uint8 peds_data_2714cc[3];
extern uint8 peds_data_2714cf[17];
extern uint32 peds_data_2714e0[12];
extern uint64 * peds_data_272700;
extern uint16 data_279c90[16];
extern float peds_data_279db0[16];
extern uint8 peds_data_279e90;
extern uint8 peds_data_279f20;
extern uint64 peds_data_279f70[4];
extern uint8 peds_data_279f90;
extern uint8 peds_data_279fe0;
extern uint8 peds_data_27a008;
extern uint8 peds_data_27a00f;
extern uint8 peds_data_27a028[4];
extern uint8 peds_data_27b6b0;
extern uint8 peds_data_27d6f5[3];
extern uint32 peds_data_27d6f8[3];
extern uint8 peds_data_27da08[3];
extern int selected_ped_model_number;  // one based number of the chosen ped model
extern uint8 * peds_data_2ca860;
extern int peds_int_2ca890;
extern int bodyguard_weapon_hash;  // weapon given to bodyguards
extern int bodyguard_count_limit;  // number setting of bodyguards, checked against 6
extern int ped_spawn_group_size;  // number setting of 1 to 6 for ped options
extern int pending_ped_option_action;  // ped option row picked in the menu, -1 for none
extern int peds_int_2ca8b8;
extern int peds_int_2ca8bc;
extern int peds_int_2cac00;
extern int int_2cad60;
extern int peds_int_2cb060;
extern int peds_int_2cb064;
extern int peds_int_2cb0a0;
extern int peds_int_2cb0a4;
extern int peds_int_2cb0a8;
extern int int_2cb0ac;
extern int peds_int_2cb0b0;
extern int peds_int_2cb0b4;
extern int peds_int_2cb0b8;
extern int peds_int_2cb0c0;
extern int peds_int_2cb170;
extern int peds_int_2cb174;
extern int peds_int_2cb178;
extern int peds_int_2cb17c;
extern int peds_int_2cb180;
extern int int_2cb184;
extern int cloud_amount_setting;  // percent setting, default 200
extern int cloud_height_setting;  // number setting, default 190, up to 2000
extern int timecycle_strength_percent;  // percent setting, default 100
extern int peds_int_2cb194;
extern int peds_int_2cb198;
extern int ped_size_percent;  // ped size setting from 10 to 100
extern int big_head_size_percent;  // head size setting from 125 to 300
extern int walk_style_original_model;  // value compared before restoring the walk style
extern uint32 peds_data_2cec60;
extern int tracked_prop_count;  // number of props or peds in the tracked list
extern int int_2df834;
extern int chaos_option_wait_frames;  // wait counter of the chaos options
extern int chaos_option_mask;  // bits of the chaos options that are on
extern int int_2df840;
extern char byte_2df844;
extern int chaos_option_radius;  // float radius used by a chaos option
extern int peds_int_2df84c;
extern int peds_int_2df850;
extern int peds_int_2e1148;
extern int16 explosion_script_parameters;  // parameter block for creating an explosion
extern int peds_int_2e1dc4;
extern int16 peds_short_2e1dc8;
extern int peds_int_2e1dcc;
extern Vec256 peds_block_2e1dd0;
extern int64 peds_long_2e1e00;
extern int peds_int_2e1e08;
extern int peds_int_2e1e0c;
extern int64 peds_long_2e1e14;
extern int peds_int_2e1e1c;
extern char peds_byte_2e1e20;
extern char peds_byte_2e1e24;
extern char peds_byte_2e1e29;
extern int64 peds_long_2e1e38;
extern int peds_int_2e1e64;
extern int peds_int_2e1ecc;
extern int64 peds_long_2e1ed0;
extern int64 peds_long_2e1ee8;
extern int64 peds_long_2e1ef0;
extern int128 peds_block_2e1f1c;
extern int is_target_filter_special;  // set for one chaos option combination
extern int nearby_ped_filter;  // choice of which nearby peds are listed
extern int picked_entity_count;  // number of picked peds or vehicles
extern int64 picked_entity_list;  // picked entities, 16 bytes each
extern int peds_int_2e2b00;
extern int nearby_list_refresh_flags;  // bits asking to rebuild the nearby ped list
extern int peds_int_2e2b08;
extern int peds_int_2e2b0c;
extern int peds_int_2e2b10;
extern int peds_int_2e2b14;
extern int peds_int_2e2b18;
extern int peds_int_2e2b1c;
extern int peds_int_2e2b20;
extern int64 ped_model_usage_table;  // short per ped model slot, nonzero when used
extern int chosen_bodyguard_model;  // model hash chosen for bodyguards
extern int animation_category_choice;  // animation category chosen for peds
extern int64 peds_long_2e2b38;
extern int peds_int_2e2b40;
extern int pending_ped_action;  // ped action picked in the menu
extern int ped_action_wait_frames;  // countdown in the ped options
extern int64 ped_record_table;  // records of peds being processed
extern uint16 spawned_ped_slot_ids[32];  // id per spawned ped slot, -1 when free
extern int spawned_ped_first_mask;  // bit mask of spawned ped slots
extern int spawned_ped_second_mask;  // second bit mask of spawned ped slots
extern int64 zombie_mode_state;  // state block of the zombie mode
extern int64 ped_parameter_copy_buffer;  // buffer a 1 KB parameter block is copied to
extern int peds_int_2e2dd8;
extern int peds_int_2e2ddc;
extern int peds_int_2e2de0;
extern int peds_int_2e2de4;
extern int ped_option_apply_delay;  // delay value set after picking a ped option
extern int64 queued_ped_handles;  // ped list block with a count at its end
extern int pending_ped_effect_action;  // action number for peds and effects
extern int int_2e2dfc;
extern uint8 peds_data_2e2f30;
extern int pending_ped_row_action;  // one based ped row picked, 0 for none
extern int64 player_ped_data_pointer;  // pointer to the player ped value in the ped options
extern int128 chosen_nearby_ped_handle;  // handle of the nearby ped picked
extern int processed_ped_type_count;  // count of peds of type 3 seen
extern int64 ped_queue_table;  // queues of peds, 1032 bytes each
extern int ped_process_count;  // peds handled in one pass, up to 50
extern int64 ped_saved_value_list;  // values saved per ped
extern int first_ped_timer_count;  // count of entries in the first timed ped list
extern int64 first_timed_ped_list;  // peds with a frame at which they are handled
extern int second_ped_timer_count;  // count of entries in the second timed ped list
extern int64 second_timed_ped_list;  // second list of peds with due frames
extern int128 delayed_task_ped_handle;  // handle of a ped that gets a task later
extern int int_2e31b0;
extern char byte_2e31b4;
extern int chaos_ped_behaviour_mode;  // behaviour mode of the chaos peds
extern int peds_int_2e31bc;
extern int peds_int_2e31c0;
extern char peds_byte_2e31c4;
extern char peds_byte_2e31c8;
extern int peds_int_2e31cc;
extern char peds_byte_2e31d0;
extern int64 zombie_ped_list;  // peds tracked by the chaos options
extern int zombie_ped_count;  // number of peds in the chaos list
extern int64 saved_ped_flag_list;  // peds with their saved flags
extern int saved_ped_flag_count;  // number of saved ped flags, up to 48
extern int has_fearless_list_changed;  // set when the ped page is opened
extern int is_first_ped_list_dirty;  // set when a ped list needs a refresh
extern int64 current_ped_job_state;  // state block checked by the ped options
extern char is_vehicle_task_running;  // set while a driving task is active
extern int is_ped_control_taken;  // set while another feature controls the ped
extern char * custom_plate_text;  // number plate text entered for vehicles
extern int64 ped_order_queue;  // queue block of ped orders
extern int peds_int_2e32e8;
extern int peds_int_2e32ec;
extern int peds_int_2e32f0;
extern int peds_int_2e32f8;
extern int peds_int_2e3300;
extern int peds_int_2e3304;
extern int peds_int_2e3308;
extern int peds_int_2e330c;
extern int peds_int_2e3310;
extern int peds_int_2e3314;
extern int peds_int_2e3318;
extern int peds_int_2e331c;
extern int peds_int_2e3320;
extern int peds_int_2e3324;
extern int peds_int_2e3328;
extern int peds_int_2e332c;
extern int peds_int_2e3334;
extern int peds_int_2e3338;
extern int64 ped_scan_result_buffer;  // buffer a 1 KB parameter block is copied to
extern int64 peds_long_2e3420;
extern int ped_scan_round_counter;  // counter that is raised then reset
extern int128 previous_target_handle;  // handle compared with the current vehicle
extern int128 selected_task_ped_handle;  // handle of the ped being given a task
extern int peds_int_2e3460;
extern int peds_int_2e3464;
extern int64 remembered_ped_handles;  // ring of 64 remembered handles
extern int remembered_ped_count;  // write position of the remembered handles
extern uint8 peds_data_2e34d0[20];
extern int peds_int_2e34e4;
extern int peds_int_2e34e8;
extern int peds_int_2e34f8;
extern int peds_int_2e34fc;
extern int has_object_list_changed;  // set when the page is opened
extern int is_second_ped_list_dirty;  // set when the object list needs a refresh
extern int64 object_scan_result_buffer;  // buffer a 1 KB parameter block is copied to
extern int nearby_object_filter;  // choice of which objects are listed
extern int peds_int_2e3618;
extern int peds_int_2e361c;
extern int peds_int_2e3620;
extern int peds_int_2e3624;
extern int peds_int_2e3628;
extern int peds_int_2e362c;
extern int peds_int_2e3630;
extern int peds_int_2e3634;
extern int selected_ped_outfit_number;  // one based number of a ped table entry
extern int peds_int_2e363c;
extern int peds_int_2e3640;
extern int peds_int_2e3644;
extern int peds_int_2e3648;
extern int marker_line_count;  // number of queued marker lines, up to 8
extern int peds_int_2e3650;
extern int peds_int_2e3654;
extern int64 targeted_ped_handles;  // handles of peds given a command
extern uint8 ped_door_keys;  // key table used with door values
extern int64 ped_door_value;  // value used with the door tables
extern uint8 ped_door_values;  // second table used with the door values
extern uint8 ped_slot_flags[16];  // byte flag per ped slot
extern int64 ped_group_lists;  // ped lists, 2056 bytes each
extern int peds_int_2e36a8;
extern int64 ped_order_list;  // list of 16 byte ped entries
extern int ped_order_choice;  // choice of up to 3 in the ped options
extern uint8 peds_data_2e36c0;
extern int int_2eaa98;
extern int ped_spawn_request_state;  // state 1 or 2 of a queued ped spawn
extern int64 ped_spawn_request_target;  // second argument of the queued ped spawn request
extern int ped_spawn_request_kind;  // kind of queued ped spawn, 9 handled by guards
extern int ped_spawn_request_variant;  // fourth argument of the queued ped spawn request
extern int ped_spawn_wait_count;  // attempt counter of the queued ped spawn
extern int64 ped_spawn_request_model;  // model hash of the queued ped spawn
extern int64 ped_spawn_model_request;  // streaming handle for the queued ped model
extern int int_2eca90;
extern uint8 peds_data_2ecaa0;
extern int64 peds_long_2ecca0;
extern int peds_int_2ecca8;
extern int is_special_ped_state_active;  // blocks scenario, freeze and menu ped actions while set
extern int int_2ed2d0;
extern int64 ped_preview_load_state;  // state of the pending ped model load, 3 near ready
extern int peds_int_2ed470;
extern int64 ped_preview_wait_frames;  // counter of the pending ped model load
extern int64 ped_preview_model_hash;  // model hash of the pending ped spawn
extern int64 ped_preview_model_request;  // streaming handle for the pending ped model
extern int peds_int_2ed490;
extern int int_2ed4a4;
extern uint8 peds_data_2ed5c0;
extern int int_2eddf8;
extern int peds_int_2eddfc;
extern int int_2ee284;
extern int is_model_option_one_enabled;  // saved switch of ped model options
extern int is_model_option_two_enabled;  // second saved switch of ped model options
extern int intimacy_route_choice;  // value of intimacy option, reset on route start
extern char peds_byte_2ee764;
extern int peds_int_2ee768;
extern int64 peds_long_2ee770;
extern int peds_int_2ee778;
extern int peds_int_2ee77c;
extern int peds_int_2ee780;
extern int peds_int_2ee784;
extern int ped_animation_choice;  // chosen index, valid up to 111
extern int128 swapped_player_ped;  // ped handle hidden during a model swap
extern int64 swap_hidden_state;  // state saved to restore visibility after swap
extern int peds_int_2ee838;
extern int peds_int_2ee83c;
extern int64 possession_state;  // low word state of ped possession
extern int peds_int_2ee848;
extern int possessed_ped_health_state;  // result saved while updating possessed ped
extern int is_possession_blocked;  // nonzero skips possession handling
extern int peds_int_2ee858;
extern int peds_int_2ee85c;
extern int peds_int_2ee860;
extern int peds_int_2ee864;
extern int128 last_flagged_player_ped;  // ped handle a flag was last applied to
extern char byte_2ee878;
extern int is_model_option_one_disabled;  // inverse of the first ped model switch
extern int is_model_option_two_disabled;  // inverse of the second ped model switch
extern int tracked_ped_count;  // number of records in the tracked ped list
extern int64 tracked_ped_list;  // pointer to records of tracked ped handles
extern int peds_int_2ee890;
extern int is_player_model_hidden;  // ped option that stops portal view hiding player
extern int peds_int_2ee89c;
extern int peds_int_2ee8a0;
extern int128 peds_block_2ee8a8;
extern int64 ped_action_last_position;  // position compared with the current one
extern int saved_invincibility_switch;  // value of switch before the staged mode
extern int saved_invisibility_switch;  // value of switch before the staged mode
extern int ghost_mode_frame_count;  // frames elapsed in the staged mode
extern int script_time_offset_level;  // multiplier for time offset and mode duration
extern char is_ped_action_allowed_flag;  // byte set and checked before a ped action
extern int peds_int_2ee8e0;
extern int peds_int_2ee8e4;
extern int peds_int_2ee8e8;
extern int64 peds_long_2ee8f0;
extern int animal_attack_chosen_index;  // index picked for animal attack
extern int animal_attack_step_count;  // counter during animal attack
extern int peds_int_2ee908;
extern int peds_int_2ee90c;
extern int animal_attack_step_started_at;  // frame count of the current attack step
extern int guards_left_to_spawn;  // remaining number of guards
extern int guard_spawn_wait_frames;  // timeout counter up to 300
extern int int_2eea10;
extern int128 guard_spawned_ped;  // ped handle of the guard being created
extern int peds_int_2eea30;
extern int128 peds_block_2eea40;
extern int64 long_2eea50;
extern int peds_int_2eea58;
extern int ped_action_saved_choice;  // saved copy of a ped menu choice
extern int128 driven_guard_entity;  // entity handle remembered for reuse in vehicles
extern int ped_action_done_bits;  // bit set by index during ped actions
extern int int_2eea74;
extern int peds_int_2eea78;
extern int peds_int_2eea7c;
extern int int_2eea80;
extern int64 guard_shared_state;  // pointer to shared guard and convoy state
extern int64 long_2eea90;
extern char peds_byte_2eea98;
extern int peds_int_2eede0;
extern int int_2eee00;
extern int pee_action_frame_state[];  // array of timing values for pee action
extern char pee_witness_count;  // counter used to react witnesses, limit 0x17
extern int peds_int_2ef060;
extern int peds_int_2ef064;
extern int peds_int_2ef068;
extern int peds_int_2ef06c;
extern int int_2ef070;
extern int int_2ef074;
extern int int_2ef07c;
extern int64 chaos_shared_block;  // pointer cleared by world chaos options
extern int chaos_next_run_at;  // clock value when the next chaos step runs
extern char peds_byte_2ef08c;
extern int peds_int_2ef098;
extern uint8 peds_data_2ef0a0;
extern int chaos_status_text;  // text buffer filled by a UTF-8 copy
extern int chaos_loop_index;  // step counter compared with a limit
extern int chaos_saved_choice;  // value saved by chaos update and read back
extern int peds_int_2ef0dc;
extern int peds_int_2ef0e0;
extern int chaos_wait_until;  // clock value plus 8 for a chaos step
extern char peds_byte_2ef0e8;
extern int chaos_retry_at;  // clock value plus 15 for a chaos step
extern int peds_int_2ef0f0;
extern uint8 peds_data_2ef100;
extern int peds_int_2ef110;
extern int is_zombie_mode_on;  // whether the chaos ped mode count is above zero
extern int peds_int_2ef118;
extern int peds_int_2ef11c;
extern Vec256 chaos_ped_counters;  // block of counters cleared by chaos update
extern int peds_int_2ef140;
extern int chaos_ped_total_count;  // counter incremented during chaos ped pass
extern int peds_int_2ef148;
extern int peds_int_2ef14c;
extern int peds_int_2ef150;
extern int64 chaos_position_owner_list;  // pointer to array written with chaos targets
extern int64 chaos_position_list;  // pointer to array of vectors for chaos targets
extern int changed_ped_flag_count;  // number of peds with changed flags to restore
extern int64 changed_ped_flag_list;  // pointer to 24-byte records of changed ped flags
extern int peds_int_2ef178;
extern int peds_int_2ef17c;
extern int peds_int_2ef180;
extern int chaos_last_intimacy_choice;  // last seen value of the intimacy option
extern int chaos_intimacy_next_at;  // clock value of the next intimacy step
extern int peds_int_2ef18c;
extern int peds_int_2ef190;
extern int64 chaos_ped_pair_list;  // pointer to list of ped handle pairs
extern int is_zombie_spread_throttled;  // runs a step only every eighth frame when set
extern int chaos_last_mode_value;  // previous mode value to detect changes
extern int peds_int_2ef1a8;
extern uint8 chaos_tracked_ped_records;  // records with ped pointer and stored id
extern int peds_int_2ef240;
extern int chaos_phase_started_at;  // clock value saved for a chaos phase
extern int peds_int_2ef248;
extern int peds_int_2ef24c;
extern int peds_int_2ef250;
extern int peds_int_2ef254;
extern int64 zombie_shared_counter;  // pointer to a counter compared with current value
extern int64 zombie_entry_list;  // pointer to records of zombie peds
extern int64 world_options_shared;  // pointer to shared world option block
extern int peds_int_2f4ca8;
extern int peds_int_2f52b8;
extern int peds_int_2f52bc;
extern char big_heads_applied_state;  // state byte of the big heads update
extern char peds_byte_2f52c1;
extern char peds_byte_2f52c2;
extern int big_heads_first_count;  // count summed during big heads update
extern int big_heads_second_count;  // second count summed during big heads update
extern int big_heads_frame_count;  // frame counter of big heads update

// ---- Phone Browser ----
extern uint8 loc_1D;
extern uint8 loc_100020;
extern uint8 locret_100040;
extern uint8 loc_100060;
extern uint8 loc_100840;
extern uint8 loc_10E00C;
extern char * phone_browser_pointer_225320[10];
extern uint8 * phone_browser_pointer_23fb20;
extern char ** phone_browser_pointer_23fb40;
extern uint8 * pointer_23fb60;
extern double phone_browser_data_240f80[2];
extern int128 phone_browser_block_241400;
extern int128 phone_browser_block_241a10;
extern char phone_browser_data_243690[8];
extern char phone_browser_data_2443c0[8];
extern char * phone_browser_text_246b89;
extern char * aIntMainVoid;
extern char * aPhoneFrameImag;
extern char * aRoot;
extern char * aGetlineindexat;
extern char * aScrollrect;
extern char * aLists;
extern char * aBookmarks;
extern char * aPhoneGetS;
extern char * aPhoneEngineFra_0;
extern char * aPhoneDrawingIn;
extern char * aPhoneS;
extern char * aWebBroweser;
extern char * aReader;
extern char * aGetlineindexof;
extern char * aWordwrap;
extern char * aAboutDemo;
extern char * aChromeDrawn;
extern char * aTileDrawn;
extern char * aNoConnection;
extern char * aChromeOpen;
extern char * aLinkedItemExam;
extern char * aABulletItem;
extern char * a1ANumberedItem;
extern char * aUrl;
extern char aFuturaBook[12];
extern char * aLink;
extern char aTrailLength[13];
extern char * aAPageIsStillLo;
extern char * aPreFormattedAn;
extern char * a2AnotherOne;
extern char * aAboutHome;
extern char * aChromeTile;
extern char * aFlashGeomRecta;
extern char * aSelectable;
extern char * aStage;
extern char * aALinkBackToThe;
extern char * aDemoPage;
extern char * aPhoneFrameText;
extern char * aBold;
extern char * aPhoneOwnPageIn;
extern char * aNoLinkSelected;
extern char * aTileFocused;
extern char * aUnderlined;
extern char * aThisSiteCanTBe;
extern char * aPhoneFieldUCha;
extern char * aItalic;
extern char * aU;
extern char * aFontFaceFont15_0;
extern char * aUFont;
extern char * aFontSize10Font;
extern char * aFontFaceFont15_2;
extern char * aP;
extern char * aPAlignCenterFo_1;
extern char * aPAlignCenterFo_3;
extern char aFontP[13];
extern char * aFontFaceFont14;
extern char * aFontFaceFont15;
extern char * aReturn0;
extern char * aInsecure;
extern char * aImg01938065536;
extern char * aPhoneMovieXHom;
extern char * aPhoneListScale;
extern char * aHttpExampleCom;
extern char * aAQuotedParagra;
extern char * aTheBrowserNeed;
extern char * aSomethingWentW;
extern char * aSquareTryAgain;
extern char * aEndOfTheDemoPa;
extern char * aTriangleTypeAn;
extern char * aInsideASentenc;
extern char * aPhoneUiAppCell;
extern char * aPhoneEngineFra_1;
extern char * aOpenAnywayNotS;
extern char * aDemoPageOfflin;
extern char * aPhoneOurAppNam;
extern char * aCode;
extern char * aFontFaceFont17;
extern char * aFontFaceFont15_1;
extern char * aAnd;
extern char * aUpAndDownGoFro;
extern char * aLeonidaWebDraw;
extern int phone_browser_data_27c840[10];
extern uint8 phone_browser_data_2c5c98[12];
extern char phone_browser_data_2c5ca4[28];
extern int phone_browser_state;  // state of the phone browser overlay
extern int int_2f3068;
extern int browser_cursor_x;  // cursor position, scaled by width 864
extern int browser_cursor_y;  // cursor position, scaled by height 1200
extern int int_2f3088;
extern int browser_pending_input_event;  // input event code queued for the loader
extern int64 browser_page_memory;  // pointer to browser page buffers
extern int browser_page_request_number;  // number of the latest requested page
extern int browser_page_built_number;  // number of the page that was built
extern int is_local_page_built;  // set once the local page exists
extern int is_browser_page_loading;  // blocks ready state while a page opens
extern int int_2f30d0;
extern int int_2f30d4;
extern int int_2f30d8;
extern int phone_browser_int_2f30dc;
extern int browser_page_input_kind;  // value set on open, gates input handling
extern char byte_2f30e4;
extern uint8 phone_browser_data_2f30e8;
extern uint8 phone_browser_data_2f30e9;
extern int browser_option_flags;  // flag bits used when opening pages
extern int int_2f3820;
extern int int_2f3824;
extern int64 phone_browser_long_2f46f8;
extern int phone_browser_int_2f653c;
extern int phone_browser_int_2fe5a8;
extern int64 browser_drawn_page_key;  // value compared to detect a new browser page
extern int phone_browser_int_2fe5b4;
extern int64 browser_last_shown_page;  // value reset to -1 when overlay is closed
extern int browser_last_cursor_x;  // cursor x last drawn, -1 means none
extern int browser_last_cursor_y;  // cursor y last drawn
extern int64 long_2fe5c8;
extern int64 browser_cursor_picture;  // picture pointer of the loader, released later
extern int phone_browser_int_3035b0;
extern int phone_browser_int_3035b4;
extern int phone_browser_int_3035b8;
extern int phone_browser_int_3035bc;
extern int phone_browser_int_3035c0;
extern int browser_scroll_max_value;  // value read from page, positive enables scroll
extern int browser_view_value;  // second value read from the drawn page
extern int browser_scroll_position;  // position saved from drawing for input
extern int phone_browser_int_3035d0;
extern int phone_browser_int_3035d4;
extern int browser_pending_scroll_steps;  // accumulated up down steps, taken when drawn
extern int browser_pending_zoom_steps;  // accumulated second step counter from input
extern int phone_browser_int_3035e0;
extern int phone_browser_int_31d6c0;
extern int64 browser_view_shared_block;  // pointer to browser view data block
extern int64 browser_shown_movie;  // movie value the overlay was built for
extern int64 phone_browser_long_31d6e0[];
extern int64 phone_browser_long_31d6e8;
extern double browser_applied_properties[2];  // last applied double values of the overlay
extern int64 phone_browser_long_31d700;
extern int64 browser_text_overlay_state;  // page number and layout of text overlay
extern int phone_browser_int_31d710;
extern int browser_overlay_item_count;  // item count of the built overlay window
extern int phone_browser_int_31d718;
extern int phone_browser_int_31d71c;
extern int phone_browser_int_31d720;
extern int phone_browser_int_31d724;
extern int64 phone_browser_long_31d728;
extern int phone_browser_int_31d730;
extern int64 browser_overlay_text_offset;  // float offset of the overlay text
extern int browser_overlay_scroll_position;  // scroll value scaled from browser data

// ---- Pictures ----
extern uint8 loc_148804;
extern char * pointer_23faa0[3];
extern uint8 * pointer_23fac0;
extern uint8 * pointer_23fb00;
extern int128 pictures_block_240e00;
extern double pictures_data_241140[2];
extern double pictures_data_241480[2];
extern int128 pictures_block_241640;
extern int128 pictures_block_241680;
extern uint64 pictures_data_2418a0[2];
extern uint64 pictures_data_241d70[2];
extern int64 pictures_long_242828;
extern uint8 pictures_data_243b28;
extern int16 pictures_short_244930;
extern int16 pictures_short_244932;
extern Vec256 pictures_block_244aa0;
extern Vec256 pictures_block_244f00;
extern Vec256 pictures_block_245020;
extern Vec256 pictures_block_2454e0;
extern char * aBlurImageDxDMg;
extern char * aAtlasImageUxUX;
extern char * aTvtFrameImageU;
extern char * aCimgUImageXDat;
extern char * aHpSlotDImageXU;
extern char * aHpSlotDTexture;
extern char * aTransform;
extern char * aColortransform;
extern char * aFlashGeomColor;
extern char * aUnload;
extern char aSaveLoad[12];
extern char * aV2gListImageD;
extern char * aHpLoadersDD;
extern char * aImg0583927178;
extern char * aImg84862247165;
extern char * aImg00;
extern char * aPaintedNoTextu;
extern char * aArtXKeptStillI;
extern char a3_0[2];
extern uint8 pictures_data_278422;
extern uint8 data_284240[112];
extern uint8 pictures_data_2842b0;
extern uint8 pictures_data_284470;
extern uint8 pictures_data_2849a0;
extern uint32 pictures_data_285400[10928];
extern uint8 pictures_data_28fec0;
extern uint16 pictures_data_2b43d0[10928];
extern uint16 data_2bf2e0[24];
extern uint16 pictures_data_2bf310[1952];
extern uint8 pictures_data_2c0250[192];
extern uint16 data_2c0c50[16];
extern uint8 pictures_data_2c0c70;
extern uint8 pictures_data_2c0d30;
extern uint16 data_2c45a0[12];
extern uint8 pictures_data_2c48f4;
extern uint32 picture_slot_textures[2];  // picture id held by each loader slot
extern uint8 * pointer_2cba60;
extern int int_2cba88;
extern int64 (*original_image_draw)(uint64, uint64, uint64, uint64, uint64, uint64);  // original image draw function called by the hook
extern int64 pictures_long_2d1700;
extern int64 long_2d1718;
extern int64 long_2d1720;
extern int64 pictures_long_2d1728;
extern int64 pictures_long_2d1730;
extern int64 long_2d1738;
extern int64 pictures_long_2d1740;
extern int64 wardrobe_preview_table;  // table of wardrobe item previews
extern int64 pictures_long_2d1758;
extern int64 pictures_long_2d1770;
extern int64 long_2e23d0;
extern Vec256 input_blocking_flags;  // flag block that blocks game input and time
extern int64 pictures_long_2eba28;
extern int int_2ecea0;
extern uint64 screen_texture_buffers[3];  // array of screen texture buffer pointers
extern int pictures_int_2f52fc;
extern uint8 data_2f9250;
extern int int_2f9270;
extern int64 long_2f9298;
extern uint8 art_load_slots;  // table of picture art load slots
extern int64 art_load_pending_one;  // nonzero while a picture art load is pending
extern int64 art_load_pending_two;  // second pending picture art load
extern int64 long_2fe588;
extern int64 long_2fe590;
extern int64 picture_slot_memory;  // pointer to picture slot buffers
extern int64 long_2fe5a0;
extern int64 picture_texture_slots[128];  // array of texture pointers exchanged on load
extern int64 pictures_long_2fe9e0;
extern int64 long_2fe9e8;
extern int64 overlay_atlas_textures[5];  // array of atlas texture pointers
extern int overlay_picture_set;  // set number used in overlay picture ids
extern int int_2ff45c;
extern int64 long_2ff468;
extern int64 long_2ff720;
extern int64 long_2ff740;
extern int64 long_2ff748;
extern int int_2ff764;
extern int64 long_2ff778;
extern int64 long_2ff780;
extern int int_30d560;
extern int int_30ddb8;
extern int int_30ddc0;
extern int pictures_int_30ddc8;
extern int loader_texture_budget_value;  // value kept by the texture budget step
extern int64 menu_bitmap_target;  // bitmap data the menu rows are drawn into
extern uint8 picture_flash_values;  // flash values used to load header pictures
extern uint8 data_30f240;
extern int blur_release_generation;  // counter bumped when blur requests are released
extern int64 long_3104a8;
extern uint8 * pictures_data_311f40;
extern Vec256 drawing_target_state;  // 32-byte state of the bitmap drawing target
extern Vec256 drawing_target_bounds;  // 32-byte second part of the drawing target
extern int64 drawing_target_bitmap;  // bitmap currently drawn into
extern int coverage_buffer_height;  // row count of the coverage buffer
extern int coverage_buffer_stride;  // row width of the coverage buffer
extern int64 tinted_icon_slots[];  // records of tinted icon text slots
extern uint8 data_3199a8;
extern int int_319ba8;

// ---- Player ----
extern char * pointer_222c50;
extern uint16 data_240ed0[8];
extern char * aVicky;
extern char * aMandy;
extern char * aSoftSwapOnSXBo;
extern char * aSXXXXX;
extern char * aSoftSwapOnInfo;
extern char * aSoftSwapOnMapV;
extern char * aSoftSwapUndoMa;
extern char * aSoftSwapVoiceI;
extern char * aKeepLookNoBase;
extern char * aKeepLookTheBas;
extern char * aLockOutfit;
extern char * aGodOffDReasons;
extern char * aPlayerSizeRese;
extern char * aKeepLookDGameL;
extern char * aRefusedThreeTi;
extern char * aNotTheSwapS;
extern char * aSoftSwapSCloth;
extern char * aSoftSwapOffS;
extern char * aSoftSwapVoiceP;
extern char aLoadThisSlotOn[24];
extern char * aSoftSwapOffSWa;
extern char * aSoftSwapSPreLo_0;
extern char aNoFavoritesYet[36];
extern char * aLockOutfitSThe;
extern char * aSSProtagonistG_0;
extern char * aOnForJasonNowL;
extern char * aOnForLuciaNowL;
extern char * aOnVoiceNotFoun;
extern char * aHurtProtectedS;
extern char * aSoftSwapVoiceT;
extern char * aSoftSwapSFinal;
extern char * aTwChuteGiveNow;
extern char * aSoftSwapSTheBo;
extern char * aPlayerSizeIdle;
extern char * aInvisibleShowD;
extern char * aPlayerSizeRequ;
extern char aJasonLucia_0[14];
extern char aArmoredSwat[13];
extern char aNpcEsp[8];
extern char * aSoftSwapSPlaye;
extern char * aSSLookStoredDI;
extern char * aSSTheGameSClot;
extern char * aSoftSwapSTheSa;
extern char * aSoftSwapSItsLo;
extern char * aSSProtagonistG;
extern char * aSoftSwapSPreLo;
extern char * aOffWasNotOn;
extern char * aJasonOffLoadYo;
extern char * aLuciaOffLoadYo;
extern char aLucia_2[22];
extern uint8 player_data_268446;
extern uint16 player_data_271420[20];
extern uint8 data_27a012[22];
extern int int_2ca7d8;
extern int int_2ca7dc;
extern int int_2ca7e0;
extern int64 long_2ca7e8;
extern int int_2ca7f0;
extern int player_int_2cb168;
extern int64 resized_player_object;  // object whose size the player size option changed
extern int64 player_long_2ceb30;
extern int128 resized_player_handle;  // handle of the player entity that was resized
extern int resized_player_model_value;  // value saved with the resized player and compared later
extern int player_int_2ceb4c;
extern int resized_player_scale_value;  // float scale written to the resized player
extern int int_2ceb54;
extern int64 height_corrected_player;  // object whose height offset was corrected
extern int height_corrected_model_value;  // value noted with the height correction
extern int player_int_2ceb64;
extern int corrected_position_x;  // x position when the height was corrected
extern int corrected_position_y;  // y position when the height was corrected
extern int player_height_offset_delta;  // float added to the player height
extern int player_int_2ceb74;
extern int corrected_player_height;  // float height the size correction expects
extern int player_int_2d1638;
extern int character_swap_records[];  // records of soft swapped characters
extern uint8 player_data_2d1840;
extern int int_2d1848;
extern int resize_ride_state;  // state used by vehicle and player size options
extern int is_character_swap_paused;  // state that holds back the soft swap
extern int64 swap_slot_table;  // table of values per character swap slot
extern int64 swap_outfit_table;  // table of outfit values of swap slots
extern uint8 player_data_2df8b0;
extern int64 swap_record_table;  // records of swaps, 288 bytes each
extern int64 soft_swap_voice_records;  // per slot records, 328 bytes each
extern int outfit_apply_slot;  // slot the outfit is applied for
extern uint8 player_data_2e0020;
extern uint32 * kept_look_item_pairs;  // item pairs saved while keeping the look
extern int player_int_2e0ddc;
extern uint32 stat_group_counters[14];  // counter pairs per stat group
extern uint8 player_data_2ebba0;
extern int ped_size_option;  // player size setting, saved and bound to a row
extern int is_wound_healing_reset_requested;  // set by menu option, cleared by wound healing
extern int int_2ee0b4;
extern int64 player_invincibility_key;  // value built when invincibility is set
extern int ped_damage_multiplier_table;  // per index damage multiplier values
extern int int_2ee6e0;
extern int128 block_2ee6e8;
extern int int_2ee6f8;
extern int int_2ee6fc;
extern int is_wound_healing_blocked;  // ped option that blocks wound healing
extern int is_wound_healing_enabled;  // ped option read by rewind and wound healing
extern int64 wound_healing_ped;  // saved value of the ped being healed
extern int64 wound_data_address;  // address of ped wound data to restore
extern int player_int_2f4dd8;

// ---- Plugins ----
extern uint8 plugins_data_23bce0;
extern char * aAllowAndStart;
extern char * aRequestedPermi;
extern char * aMousechildren;
extern char * aDataLeonidaMod_0;
extern char * aCancel_0;
extern char * aDataLeonidaMod;
extern char * aChangesNeedARe;
extern char * aRemovechild;
extern char * aMouseenabled;
extern char * aLnlua4uhud;
extern char * aCopyItsAsiOrDl;
extern char * aItClosedTheGam;
extern char * aNoModsYetCopyO;
extern char * aItEndsWhenYouC;
extern int64 plugin_shared_data;  // pointer to plugin records and state
extern uint8 plugins_data_2ff7a8;
extern int plugins_int_2ff7b0;
extern int64 plugins_long_2ff7c0;
extern int mods_page_selected_control;  // index of the toggled control on the mods page
extern int is_mods_page_refresh_needed;  // set when the mods page opens
extern int lua_hud_child_count;  // number of HUD layer children left to remove
extern uint8 lua_hud_layer_value;  // flash value of the plugin HUD layer
extern int plugins_int_311fa0;
extern uint8 lua_hud_removed_child;  // flash value of the child being removed

// ---- Portals ----
extern int64 inside_4062();
extern uint8 loc_12180;
extern uint8 loc_121E8;
extern uint8 loc_1222C;
extern uint8 loc_1228C;
extern uint8 loc_1228E;
extern uint8 loc_123B2;
extern uint8 loc_123C8;
extern uint8 loc_12530;
extern uint64 portals_data_2226a0[6];
extern uint8 portals_data_2226e0[64];
extern uint8 portals_data_225d30;
extern uint8 portals_data_2403c4[4];
extern int128 portals_block_240d50;
extern int128 portals_block_240e30;
extern int128 portals_block_241600;
extern int128 portals_block_2417e0;
extern uint8 portals_data_241960;
extern int128 portals_block_241dc0;
extern int128 portals_block_242610;
extern float portals_data_242878[2];
extern uint32 portals_data_242d70[2];
extern uint8 portals_data_242ed8;
extern float portals_data_243de0[2];
extern float data_243ea0[2];
extern float portals_data_243f18[2];
extern uint8 portals_data_2469b8;
extern uint8 portals_data_2469d0;
extern char aUnderSomebody[15];
extern char aDriveInAirOnWa[43];
extern char * aPortalViewFunc;
extern char * aPortalViewOnPh;
extern char * aPortalDSAtDDDC;
extern char * aPortalDoubleDS;
extern char * aUnderACar;
extern char aNotInACar[13];
extern char * aPortalViewTheP;
extern char * aAThing;
extern char * aNoRoomForAPort;
extern char aGivenUpTheirPa[35];
extern char * aNothingInRange;
extern char * aPortalViewAPic;
extern char * aPortalDInAtDDD;
extern char * aPortalAShotInt;
extern char * aPortalsShutOnD;
extern char * aPortalHisCarIn;
extern char * aPortalSXInAtDW;
extern char * aPortalViewTheS;
extern float * portals_data_27b824;
extern uint8 portals_data_27b830;
extern uint64 data_27b840[12];
extern uint8 portals_data_27b8a0[16];
extern uint8 portals_data_27b8b0;
extern uint8 portals_data_27b91c;
extern float * portals_data_27b928;
extern uint8 portals_data_27b934;
extern uint32 portals_data_27b940[3];
extern float portals_data_27b94c[3];
extern float * portals_data_27b958;
extern float portals_data_27b964[6];
extern uint8 portals_data_27b97c;
extern float portals_data_27b988[3];
extern uint8 portals_data_27b994;
extern uint8 data_27d2b8;
extern uint8 data_27d740;
extern uint8 portals_data_27d820;
extern int portals_int_2c9034;
extern int portals_int_2c9040;
extern int portals_int_2c9044;
extern int portals_int_2c9048;
extern int portal_geometry_buffer_index;  // which portal geometry buffer is in use, negative for none
extern int portals_int_2cb34c;
extern int portals_int_2cb350;
extern int portals_int_2cb354;
extern int is_portal_teleport_forced;  // portal gun state that allows teleport of entities
extern uint8 portal_placement_data;  // floats and switches of the two portals
extern int int_2cb5c8;
extern int64 portal_forward_vector;  // two floats of the direction for portal placing
extern int portal_base_height;  // float used when placing a portal beside the player
extern char byte_2cb5da;
extern uint8 portals_data_2cb808;
extern uint8 portals_data_2cb80c;
extern int64 portal_view_buffers;  // memory of the portal view geometry
extern int64 portal_view_phase_pointer;  // installed portal render phase, 0 when removed
extern int64 portal_draw_job_info;  // info pointer used by the portal draw job
extern int portals_int_2cd540;
extern int portals_int_2cd544;
extern int portals_int_2cd548;
extern int portals_int_2cd54c;
extern int portals_int_2cd550;
extern int portal_draw_flags;  // bit flags of the portal drawing
extern int int_2cd620;
extern int int_2cd624;
extern int portals_int_2cd628;
extern int portals_int_2cd638;
extern int is_render_shutdown_started;  // set when rendering is shutting down
extern uint8 data_2cd650;
extern int64 long_2cd940;
extern int portal_override_mode;  // 0 or 3, override mode of the portal view
extern int int_2cd9b0;
extern int16 short_2d0e20[];
extern int64 portal_phase_vtable_copy[];  // copied table used by the portal view phase
extern int64 portals_long_2d0e48;
extern uint8 portals_data_2d0e70;
extern int64 portals_long_2d0ef0;
extern int64 portals_long_2d0f08;
extern int64 portals_long_2d0f10;
extern int64 original_portal_phase;  // render phase object saved while replaced
extern int int_2d0f38;
extern uint8 data_2d0f3c;
extern int portal_records[];  // data of the first of the two portals
extern char portals_byte_2d1024;
extern int portals_int_2d10b8;
extern char portals_byte_2d10bc;
extern int portal_pair_state;  // portal state cleared with both portals
extern int is_portal_gun_enabled;  // switch of the portal gun
extern char is_portal_shot_held;  // set while a portal shot input is down
extern int64 raycast_hit_position_xy;  // x and y of the last raycast hit
extern int raycast_hit_position_z;  // height of the last raycast hit
extern int is_player_control_blocked;  // state that blocks player movement features
extern int portal_shot_request_bits;  // two bits requesting which portal to fire
extern char is_portal_gun_armed;  // toggle compared with whether a portal exists
extern int64 long_2f1ef8;  // two 92-byte records of the placed portals
extern int portals_int_2f1f00;
extern char is_first_portal_open;  // open flag of the first portal record
extern float * portals_data_2f1f54;
extern char is_second_portal_open;  // open flag of the second portal record
extern char portals_byte_2f1fb0;
extern char is_portal_crossing_enabled;  // allows entities and view to pass through
extern char portals_byte_2f1fb2;
extern char is_portal_view_passing;  // set when the player view goes through
extern char portal_view_exit_index;  // portal index the view came through
extern int portals_int_2f1fb8;
extern int portals_int_2f1fbc;
extern int portals_int_2f1fc0;
extern int portals_int_2f1fc4;
extern int portals_int_2f1fc8;
extern int portal_raycast_count;  // counter of portal surface raycasts
extern int portals_int_2f1fd0;
extern Vec256 portals_block_2f1fd4;
extern Vec256 portals_block_2f1ff4;
extern uint8 data_2f2020;
extern int portal_toggle_timer;  // float time accumulated up to half a second
extern char portals_byte_2f2028;
extern Vec256 portal_view_frame;  // camera frame mapped through portals
extern int64 portal_view_forward_axis;  // forward axis of the portal view
extern int portals_int_2f2044;
extern int64 portal_view_right_axis;  // second axis of the portal view
extern int64 portal_view_position;  // camera position used for portal view
extern int portals_int_2f205c;
extern int64 portal_blend_offset;  // view offset blended after passing a portal
extern int int_2f208c;
extern int64 long_2f209c;
extern int128 block_2f20a4;
extern int portal_view_blend_flags;  // bytes marking an active view blend
extern Vec256 portal_blend_start_view;  // 92-byte view captured for blending
extern Vec256 portals_block_2f20dc;
extern uint8 data_2f2108;
extern Vec256 portal_exit_frame;  // frame used for portal local coordinates
extern Vec256 portals_block_2f2138;
extern uint128 data_2f2164;
extern int portals_int_2f2174;
extern uint8 portals_data_2f2180;
extern char portals_byte_2f2190;
extern char portals_byte_2f2191;
extern char portals_byte_2f2192;
extern char portals_byte_2f2193;
extern int portal_exit_local_position;  // position mapped to the other portal
extern int portals_int_2f2198;
extern int portals_int_2f219c;
extern int portal_exit_velocity_x;  // x velocity given after passing a portal
extern int portal_exit_velocity_y;  // y velocity given after passing a portal
extern int portal_fall_speed;  // vertical speed with gravity applied
extern float * portal_exit_flat_direction;  // flat direction out of the exit portal
extern int portals_int_2f21b8;
extern int portals_int_2f21bc;
extern int portals_int_2f21c0;
extern int64 portal_hidden_player;  // player handle hidden and invincible for portal
extern int64 portals_long_2f21d0;
extern char portals_byte_2f21d8;
extern int portals_int_2f21dc;
extern int64 long_2f21e0;
extern int int_2f21e8;
extern int portal_invincibility_time_left;  // float time left of portal invincibility
extern int portals_int_2f21f0;
extern char is_portal_invincibility_on;  // set while portal made player invincible
extern int portals_int_2f21f8;
extern int portals_int_2f21fc;
extern int portals_int_2f2200;
extern char portal_frozen_stage[];  // stage byte of an entity frozen by a portal
extern char portals_byte_2f2209;
extern char portal_blend_source_index;  // portal record used to capture the view
extern Vec256 portals_block_2f220c;
extern float * portals_data_2f223c;
extern int64 portals_long_2f2248;
extern int portals_int_2f2250;
extern int128 portal_frozen_entity;  // entity handle frozen while passing
extern int64 portals_long_2f2260;
extern char is_portal_entity_frozen;  // set while the passing entity is frozen
extern char portals_byte_2f2270;  // mode set by set_portal_override_mode
extern char portals_byte_2f2274;
extern int portals_int_2f2278;
extern int64 portals_long_2f2280;
extern int64 portal_draw_data;  // pointer used when drawing a portal
extern uint32 portals_data_2f22b0[2];
extern uint32 portals_data_2f22b8[6];
extern uint32 portal_effect_slots[24];  // array of values written by the portal gun
extern uint8 portal_crossing_entities;  // entity handles tracked for passing portals
extern int portals_int_2f23f0;
extern char portals_byte_2f23f4;
extern int portals_int_2f23fc;
extern int portals_int_2f2400;
extern int128 preview_object_handles[6];  // table of 16-byte preview object handles
extern int64 long_2f4a28;
extern int portal_object_slot_cursor;  // copy of the object slot index for portal objects
extern int int_2f4a34;
extern int portal_object_index;  // index plus one of the ensured portal object
extern int64 portal_object_position;  // position of the portal object
extern uint8 portals_data_2f4e20;
extern int64 portal_effect_center;  // portal position and data used to draw it
extern int portal_effect_radius;  // size value of the drawn portal
extern int portal_effect_half_height;  // height value used when drawing the portal
extern int portal_effect_vertical_offset;  // vertical offset scaled for portal exit
extern int portal_effect_color_choice[];  // colour option of the portal effect
extern int64 portal_effect_entity;  // entity record the portal effect follows
extern int64 portal_effect_normal;  // direction used for portal ring points
extern Vec256 portal_effect_points;  // 32-byte point data of the portal drawing
extern uint8 data_2f5148;
extern char is_portal_view_phase_installed;  // set when the portal view phase is installed

// ---- Radio ----
extern int128 radio_block_240bf0;
extern int128 radio_block_240c00;
extern int128 radio_block_2410f0;
extern int128 radio_block_241100;
extern int128 radio_block_2412d0;
extern uint8 radio_data_2415b0;
extern int128 block_241a70;
extern int128 block_241e50;
extern int128 block_242220;
extern int128 block_2422e0;
extern int128 block_242490;
extern char radio_data_2430c8[8];
extern uint32 radio_data_244040[2];
extern char * aNobody;
extern char aNoLongerHeardB[19];
extern char * aWaitingForAirp;
extern char * aNoBox;
extern char * aStationsBoxX;
extern char * aAirplayCoverBu;
extern char * aPlayerCoverBuf;
extern char * aPlayerBoxXRing;
extern char * aRadioCustomSta;
extern char * aTimeout;
extern char * aTrackList;
extern char * aNoMusicList;
extern char * aSent;
extern char * aRadioOwnRadioS;
extern char * aShowsOurs;
extern char * aNoSongs;
extern char * aRadioPreviousS;
extern char * aRadioBackToDSO;
extern char * aRadioPlaySTrac;
extern char * aRadioCustomSta_1;
extern char * aPlayerSourceD0;
extern char * aAirplayLabelXS;
extern char * aAirplayTunedDS;
extern char * aPlayerCommandD;
extern char * aAirplayCarrier;
extern char * aLeonidaPlayer;
extern char * aNotTunedGaveUp;
extern char * aTuneIn;
extern char * aNotHidden;
extern char * aNoClock;
extern char * aWasAnotherSong;
extern char * aNewMacSong;
extern char * aNowPlaying;
extern char * aOurRing;
extern char * aHelperNotRunni_0;
extern char * aHelperNotRunni;
extern char * aAlive;
extern char * aNotInTheGame;
extern char * aSongNeverCame;
extern char * aSongStarted;
extern char * aNotConnected;
extern char * aPaused;
extern char aOriginalEngine[31];
extern char * aNotOnTheWheelS;
extern char * aTuned;
extern char * aLostPackageRel;
extern char aGarageFileNotL[23];
extern char * aAirplayLeftCar;
extern char * aPlayerTunedDHe;
extern char * aRadioCustomSta_0;
extern char * aPlayerRingSGen;
extern char * aAirplayRingXDB;
extern char * aRadioCustomSta_2;
extern char * aRadioEveryCarT;
extern char * aRadioOnFootDRa;
extern char * aRadioSkipDSOnX;
extern char * aRadioSD;
extern char * aRadioBack10SOn;
extern char * aRadioTuneToDXD;
extern char * aRadioCustomSta_3;
extern char * aRadioStationDD;
extern char * aLeonidavi;
extern char * aNotFound;
extern char * aAirplayRingAll;
extern char * aRadioShopClubC;
extern char * aRadioShopClubS;
extern char * aAirplayCarrier_0;
extern char * aAirplayCarrier_1;
extern char * aRadioStationXR;
extern char * aStationsSlotDC;
extern char * aRadioStationXA;
extern char * aRadioEveryCarX;
extern char * aAirplayStation;
extern char * aFailedNoSongIn;
extern char * aAgain;
extern char * aAirplayTextLab;
extern char * aRadioShopClubT;
extern char * aAirplayOurStat;
extern char * aAirplayNowPlay;
extern char * aPlayerNowPlayi;
extern char * aStation_0;
extern char * aHidden_1;
extern uint8 data_266790;
extern char aLucretiaMyRefl[23];
extern float radio_data_2c1360[10];
extern uint8 radio_data_2c1388[8];
extern float radio_data_2c1390[8];
extern int16 radio_text_2c13b0[5];
extern int radio_data_2c73e4[3];
extern int int_2ca118;
extern int int_2ca11c;
extern int radio_data_2ca120;
extern int sorted_list_page_id;  // which list the sorted order was built for, -1 to rebuild
extern int radio_list_cache_id;  // cached radio list marker, -2 forces a rebuild
extern int current_station_name_hash;  // name hash of the radio station playing
extern int radio_data_2cb364;
extern int radio_data_2cb368;
extern int radio_int_2cb36c;
extern int radio_track_position_ms;  // play position of the current radio track
extern int radio_int_2cb378;
extern int64 current_radio_track_id;  // id of the track playing on the radio
extern int radio_int_2cb388;
extern int radio_int_2cb390;
extern int radio_int_2cb394;
extern int radio_int_2cb398;
extern int radio_int_2cb39c;
extern int radio_int_2cb3a0;
extern int last_station_announced;  // station index last handled, -1 for none
extern int radio_menu_option_value;  // radio setting changed from the menu
extern int radio_int_2cb3ac;
extern int menu_audio_left_level;  // value handed to the menu audio mixer
extern int menu_audio_right_level;  // second value handed to the menu audio mixer
extern int radio_boost_setting;  // radio setting changed from the menu
extern int radio_last_seen_value;  // value compared to send radio updates
extern int radio_action_request;  // radio action picked in the menu
extern int locked_station_name_hash;  // name hash of the station kept playing
extern int is_radio_paused_custom;  // radio playback state shown on the page
extern int is_radio_track_timer_on;  // radio switch used for playback position
extern int custom_station_id;  // station id of the first custom station
extern int second_custom_station_id;  // station id of another custom station
extern int64 menu_audio_source_state;  // state handed to the menu audio mixer
extern int radio_page_option_value;  // radio setting changed from the menu
extern int portal_hum_volume;  // float loudness passed to the menu audio
extern int int_2d8ecc;
extern uint32 venue_station_slots[8];  // station ids of the venue radio slots
extern int radio_int_2d8ef0;
extern uint8 radio_data_2d8ef4;
extern int current_station_track_hash;  // value of the track of the station
extern int station_request_retry_count;  // countdown of the station track request
extern int64 requested_station_track_list;  // track list that was requested
extern int64 radio_long_2eb850;
extern int radio_data_wait_frames;  // countdown of 90 while waiting for radio data
extern int radio_int_2eb85c;
extern int64 station_track_table;  // loaded table of station tracks
extern int128 radio_block_2eb870;
extern int radio_int_2eb880;
extern uint32 data_2f2290[6];
extern int radio_menu_switch_one;  // radio page switch read by radio update
extern int is_custom_radio_enabled;  // radio switch that enables custom track list
extern int radio_player_switch;  // radio page switch needing the player ped
extern int radio_vehicle_switch;  // second radio page switch
extern int radio_shared_state_switch;  // radio switch packed into the shared state word
extern int int_2f27e4;
extern char radio_station_heard_mask;  // bit mask tested per station
extern uint8 radio_data_2f27f0;
extern Vec256 radio_block_2f2800;
extern Vec256 radio_block_2f2830;
extern uint8 radio_data_2f2928;
extern uint8 radio_data_2f2934;
extern uint32 data_2f2940[8];
extern uint8 radio_data_2f2960;
extern char radio_byte_2f29c0;
extern int int_2f29c4;
extern int radio_int_2f29c8;
extern int radio_int_2f29cc;
extern int radio_retry_at;  // clock value of the next retry with backoff
extern int64 radio_shared_block;  // pointer to shared radio data
extern int64 radio_long_2f2a88;
extern int128 radio_last_vehicle;  // handle pair compared to detect a change
extern int radio_int_2f2ab0;
extern int radio_change_seen_at;  // clock value set on a radio change
extern int radio_apply_started_at;  // clock value used for a 45 frame delay
extern int radio_int_2f2abc;
extern int radio_int_2f2ac0;
extern int radio_int_2f2ac4;
extern int radio_int_2f2ac8;
extern int radio_int_2f2acc;
extern int radio_int_2f2ad0;
extern int64 radio_emitter_handles;  // pointer to handles passed to a native
extern int radio_int_2f2b08;
extern uint32 radio_channel_volumes[7];  // float volume values used in audio mixing
extern int media_player_state_bits;  // state bits of the player, bit 0 checked
extern int media_player_feature_bits;  // bits of available commands, bit 1 checked
extern int radio_int_2f2b34;
extern int radio_int_2f2b38;
extern int radio_int_2f2b40;
extern char radio_byte_2f2b44;
extern char radio_byte_2f2b45;
extern Vec256 now_playing_text_one;  // 32-byte text of the playing item
extern Vec256 now_playing_text_two;  // second 32-byte text of the playing item
extern Vec256 radio_block_2f2b90;
extern int64 media_item_table;  // pointer to records holding item texts
extern Vec256 now_playing_text_three;  // 32-byte text shown on the radio page
extern Vec256 radio_block_2f2be0;
extern Vec256 radio_block_2f2c00;
extern int64 media_info_table;  // pointer to records with item information
extern int int_2f2c28;
extern int int_2f2c30;
extern int station_heard_counter;  // counter compared to detect recent playback
extern int radio_int_2f2c38;
extern int radio_int_2f2c3c;
extern int radio_int_2f2c40;
extern Vec256 radio_block_2f2c50;
extern Vec256 radio_block_2f2c70;
extern Vec256 media_artist_text;  // 32-byte text compared and shown on radio page
extern Vec256 radio_block_2f2cb0;
extern Vec256 radio_block_2f2cd0;
extern Vec256 media_title_text;  // second 32-byte text compared and shown
extern Vec256 radio_block_2f2d10;
extern Vec256 radio_block_2f2d30;
extern int radio_int_2f2d50;
extern uint8 * radio_data_2f2d60;
extern char * radio_label_text_one;  // radio label text buffer
extern char * radio_label_text_two;  // second radio label text buffer
extern int radio_int_2f2e60;
extern char radio_byte_2f2e64;
extern uint8 radio_data_2f2e70;
extern int64 radio_long_2f2e78;
extern int64 radio_long_2f2e88;
extern int radio_queue_sent_at;  // clock value of the last radio request
extern int radio_int_2f2e94;
extern int radio_int_2f2e98;
extern int radio_buffer_toggle;  // flips between two buffers each request
extern int radio_int_2f2ea0;
extern int radio_int_2f2ea8;
extern int64 radio_long_2f2eb0;
extern char radio_byte_2f2eb8;
extern int television_station_count;  // number of television stations
extern char byte_2f2edc;
extern uint32 data_3020b0[7];
extern int int_3020cc;
extern int int_3020d0;
extern int int_3020d4;
extern int int_3020d8;
extern int int_3020dc;
extern int int_3020e0;
extern int int_3020e4;
extern int64 radio_long_3020e8;
extern int16 radio_short_3020f0;
extern int radio_int_3022f0;
extern int radio_int_3022f4;
extern int64 audio_stream_position;  // sample position compared with a drift limit
extern uint8 tone_voice_slots;  // voice records used by the menu audio
extern uint8 radio_data_302350;
extern int radio_int_3024a0;
extern int radio_int_3024a8;
extern uint8 audio_voice_filter_state;  // float filter states per audio voice
extern int audio_output_filter_level;  // low pass filtered audio value
extern int radio_int_3024e8;
extern uint8 audio_voice_timers;  // per voice sample positions
extern int radio_int_30256c;
extern int radio_int_302570;
extern int radio_int_302574;
extern int radio_int_302578;
extern int64 radio_long_30257c;
extern int radio_int_302584;
extern int radio_int_302588;
extern int radio_int_30258c;
extern int radio_int_302590;
extern char radio_byte_302594;
extern uint8 radio_data_302595;

// ---- Relationships ----
extern uint8 relationships_data_2419f0;
extern char * aIntimacyIsNotP;
extern char * aIntimacyNotNow;
extern char * aRouteSetGoHome;
extern char * aRouteHomeSetFi;
extern char * aRelSetCapDLowD;
extern char * aIntimacyLevelD;
extern int int_2caf98;
extern int int_2ee664;
extern int int_2ee668;
extern int int_2ee66c;
extern int int_2ee670;

// ---- Rewind ----
extern uint8 loc_30020;
extern uint8 loc_54F08;
extern uint8 loc_5BD98;
extern uint8 loc_64598;
extern uint8 loc_147DB0;
extern uint8 loc_148F04;
extern uint8 loc_148F2C;
extern uint8 loc_148F34;
extern uint8 loc_148F38;
extern uint8 loc_160F00;
extern uint8 loc_1638A8;
extern uint8 loc_1638C4;
extern uint8 loc_1638C8;
extern uint8 loc_1638CC;
extern uint8 loc_1638D0;
extern uint8 loc_164210;
extern uint8 loc_164220;
extern uint8 loc_164260;
extern uint8 loc_16C6B8;
extern uint8 loc_16C6D0;
extern uint8 loc_16C6E4;
extern uint8 loc_16C6F8;
extern uint8 loc_16D0E8;
extern uint8 loc_16DCF4;
extern uint8 loc_1804E8;
extern uint8 loc_1E8FD0;
extern uint8 loc_1E9408;
extern uint8 loc_1E9474;
extern uint8 loc_1E995A;
extern uint8 loc_1E9964;
extern uint8 loc_1E9990;
extern uint8 loc_1EA7C0;
extern uint8 loc_1EA810;
extern uint8 loc_1EC5F8;
extern uint8 loc_1ED2B8;
extern uint8 loc_1F0538;
extern uint8 loc_1F3138;
extern uint8 loc_1F3150;
extern uint8 loc_2013C4;
extern uint8 loc_2013D4;
extern uint8 loc_2013F8;
extern uint8 loc_2013FC;
extern uint8 loc_201404;
extern uint8 loc_201428;
extern uint8 loc_201444;
extern uint8 rewind_data_240550;
extern int128 block_241cd0;
extern int128 rewind_block_2424d0;
extern float rewind_data_242fb0[2];
extern uint8 rewind_data_243488;
extern uint8 rewind_data_243d90;
extern float rewind_data_243fd0[2];
extern uint8 rewind_data_2442e8;
extern uint8 data_2447f0;
extern float rewind_data_244870[2];
extern Vec256 block_244a60;
extern Vec256 rewind_block_244c20;
extern Vec256 rewind_block_244d00;
extern Vec256 rewind_block_244fc0;
extern Vec256 rewind_block_245220;
extern char * aRewindSoundOff;
extern char * aRewindStartUMs;
extern char * aRewindEndUMsWo;
extern char * aRewindSoundLis;
extern uint8 rewind_data_27e488;
extern uint8 rewind_data_27e690;
extern uint8 rewind_data_27e6ac;
extern uint8 rewind_data_27e748;
extern int rewind_int_2cb744;
extern uint8 * rewind_pointer_2cb748;
extern int rewind_int_2cb750;
extern uint8 rewind_data_2cb760;
extern int rewind_int_2cb7f0;
extern int int_2cb7f4;
extern int int_2d0008;
extern int64 long_2d0014;
extern int int_2d001c;
extern int64 long_2d0024;
extern int player_state_flags;  // bit flags of the player state, bit 4 blocks actions
extern int64 camera_frame_data;  // shared data block guarded by a lock flag
extern int is_rewind_effect_on;  // set while the time rewind effect runs
extern Vec256 block_2e0d20;
extern Vec256 rewind_block_2e0d40;
extern Vec256 rewind_block_2e0d60;
extern Vec256 rewind_block_2e0d80;
extern uint128 rewind_data_2e0da0;
extern int64 rewind_long_2e0da8;
extern int64 rewind_long_2e0db0;
extern Vec256 rewind_block_2e0db8;
extern int int_2f5ae4;
extern int64 rewind_shared_state;  // pointer to rewind control data
extern int is_rewind_active;  // nonzero while rewind runs or is held
extern int rewind_position_value;  // value from rewind history, zero on reset
extern int rewind_history_seconds;  // history length divided by 1000
extern int rewind_entity_flag_byte;  // byte from rewind data, cleared on reset
extern int rewind_world_duration;  // world value logged at rewind end
extern int rewind_elapsed_ms;  // milliseconds covered by the rewind
extern int rewind_status_packed;  // elapsed time and history length for pad hook
extern int rewind_last_active_frame;  // clock value of the last rewind update
extern int rewind_int_2f5b18;
extern int rewind_screen_tint;  // tint value applied to the screen
extern int rewind_int_2f5b20;
extern int rewind_int_2f5b24;
extern int rewind_int_2f5b28;
extern int64 rewind_tracking_block;  // pointer to tracked entities awaiting restore
extern int rewind_int_2f5b38;
extern int rewind_int_2f5b3c;
extern int rewind_int_2f5b40;
extern uint8 rewind_data_2f5b44;
extern int rewind_int_2f5b48;
extern int rewind_int_2f5b4c;
extern uint8 rewind_data_2f5b50;
extern uint8 rewind_data_2f5b54;
extern int rewind_int_2f5b58;
extern int rewind_int_2f5b5c;
extern int64 rewind_paint_texture;  // 512 by 512 paint texture of the effect
extern int64 rewind_long_2f5bc8;
extern int rewind_int_2f5bd0;
extern int rewind_texture_index;  // current index of the paint texture, -1 none
extern uint8 rewind_data_2f5c98;
extern int64 rewind_history_data;  // pointer to the rewind history block
extern uint8 rewind_data_2f5cb0;
extern int rewind_int_2f5d70;
extern int rewind_int_2f5d74;
extern int64 rewind_vehicle_list;  // pointer to recent vehicle records
extern int rewind_int_2f5d80;
extern int rewind_int_2f5d84;
extern int rewind_int_2f5d88;
extern int rewind_int_2f5d8c;
extern int rewind_int_2f5d90;
extern int rewind_int_2f5d94;
extern int rewind_int_2f5d98;
extern int rewind_int_2f5da0;
extern int rewind_int_2f5da4;
extern int rewind_int_2f5da8;
extern int rewind_int_2f5dac;
extern int rewind_int_2f5db0;
extern int rewind_int_2f5db4;
extern int rewind_frame_time_us;  // microseconds spent in one rewind update
extern int rewind_longest_frame_us;  // longest rewind update time seen
extern int rewind_int_2f5dc0;
extern int rewind_int_2f5dc4;
extern int rewind_int_2f5dc8;
extern uint32 rewind_data_2f5dd0[9];
extern int rewind_int_2f5df4;
extern int rewind_int_2f5df8;
extern int rewind_int_2f5dfc;
extern uint8 rewind_data_2f5e00;
extern int rewind_int_2f5f80;
extern int rewind_int_2f5f84;
extern int rewind_int_2f5f88;
extern int rewind_int_2f5f8c;
extern int rewind_int_2f5f90;
extern int rewind_int_2f5f94;
extern int rewind_int_2f5f98;
extern int rewind_int_2f5f9c;
extern int rewind_int_2f5fa0;
extern int rewind_int_2f5fa4;
extern int rewind_int_2f5fa8;
extern int rewind_int_2f5fac;
extern int rewind_int_2f5fb0;
extern int rewind_int_2f5fb4;
extern int rewind_int_2f5fb8;
extern int rewind_int_2f5fbc;
extern int rewind_int_2f5fc0;
extern int rewind_int_2f5fc4;
extern int rewind_int_2f5fc8;
extern int rewind_int_2f5fcc;
extern int rewind_int_2f5fd0;
extern int rewind_int_2f5fd4;
extern int rewind_int_2f5fd8;
extern int rewind_int_2f5fdc;
extern int rewind_int_2f5fe0;
extern int rewind_int_2f5fe4;
extern int rewind_int_2f5fe8;
extern int rewind_int_2f5fec;
extern int rewind_int_2f5ff0;
extern int rewind_int_2f5ff4;
extern int rewind_int_2f5ff8;
extern int rewind_int_2f5ffc;
extern int rewind_int_2f6000;
extern int rewind_int_2f6004;
extern int rewind_int_2f6008;
extern int rewind_int_2f600c;
extern int rewind_int_2f6010;
extern int rewind_int_2f6014;
extern int rewind_int_2f6018;
extern int rewind_int_2f601c;
extern int rewind_int_2f6020;
extern int rewind_int_2f6024;
extern int int_2f6028;
extern int rewind_int_2f602c;
extern int rewind_int_2f6030;
extern int rewind_int_2f6034;
extern int rewind_int_2f6038;

// ---- Runtime ----
extern uint32 int_23fc14;
extern uint32 int_23fc24;
extern uint32 menu_draw_int_23fc3c;
extern uint32 int_23fc40;
extern uint32 int_23fc90;
extern uint32 int_23fc94;
extern uint32 int_23fc9c;
extern uint32 menu_draw_int_23fcac;
extern uint32 int_23fd10;
extern uint32 int_23fd18;
extern uint32 int_23fd1c;
extern uint32 int_23fd30;
extern uint32 menu_draw_int_23fd34;
extern uint32 int_23fd6c;
extern uint32 int_23fd88;
extern uint32 menu_draw_int_23fda4;
extern uint32 int_23fda8;
extern uint32 int_23fe10;
extern uint32 menu_draw_int_23fe2c;
extern uint32 int_23fe30;
extern uint32 int_23fe98;
extern uint32 menu_draw_int_23feb8;
extern uint32 int_23ff00;
extern uint32 int_23ff04;
extern uint32 int_23ff14;
extern uint32 menu_draw_int_23ff18;
extern uint32 int_23ff64;
extern uint32 int_23ff68;
extern uint32 int_23ffc8;
extern uint32 int_23ffcc;
extern uint32 int_23ffe0;
extern uint32 int_23fff8;
extern uint32 int_240034;
extern uint32 int_240038;
extern uint32 int_24003c;
extern uint32 int_240040;
extern uint32 int_240048;
extern uint32 int_24004c;
extern uint32 int_240058;
extern uint32 int_24005c;
extern uint32 int_24006c;
extern uint32 int_240070;
extern uint32 menu_draw_int_240084;
extern uint32 int_240088;
extern uint32 int_2400ec;
extern uint32 menu_draw_int_2400f0;
extern uint32 int_240138;
extern uint32 int_24014c;
extern uint32 int_240164;
extern uint32 menu_draw_int_240168;
extern uint32 menu_draw_int_24016c;
extern uint32 int_240170;
extern uint32 int_2401d4;
extern uint32 int_2401e0;
extern uint32 menu_draw_int_2401f0;
extern uint32 int_2401f4;
extern uint32 int_24022c;
extern uint32 int_240234;
extern uint32 int_240238;
extern uint32 int_240268;
extern uint32 menu_draw_int_24026c;
extern uint32 int_2402b4;
extern uint32 int_2402c0;
extern uint32 int_2402c8;
extern uint32 int_2402d4;
extern uint32 int_2402e8;
extern uint32 int_24033c;
extern uint32 int_240344;
extern uint32 int_24035c;
extern uint32 int_240368;
extern uint32 int_2403c8;
extern uint32 int_2403d4;
extern uint32 int_2403e8;
extern uint32 menu_draw_int_240480;
extern uint32 menu_draw_int_240484;
extern uint32 menu_draw_int_240488;
extern uint32 int_24048c;
extern uint32 menu_draw_int_240490;
extern uint32 int_24050c;
extern uint32 int_240510;
extern uint32 int_240554;
extern uint32 int_240558;
extern uint32 int_240568;
extern uint32 int_240590;
extern uint32 int_2405d8;
extern uint32 int_2405e4;
extern uint32 int_2405e8;
extern uint32 int_2405ec;
extern uint32 int_2405fc;
extern uint32 int_240608;
extern uint32 menu_draw_int_24060c;
extern uint32 int_240660;
extern uint32 int_240664;
extern uint32 menu_draw_int_2406b4;
extern uint32 menu_draw_int_2406bc;
extern uint32 int_240714;
extern uint32 menu_draw_int_240728;
extern uint32 menu_draw_int_24072c;
extern uint32 int_240764;
extern uint32 int_2407a0;
extern uint32 menu_draw_int_2407a4;
extern uint32 menu_draw_int_2407a8;
extern uint32 int_2407dc;
extern uint32 int_2407ec;
extern uint32 int_24080c;
extern uint32 int_240870;
extern uint32 menu_draw_int_240874;
extern uint32 int_240878;
extern uint32 menu_draw_int_24087c;
extern uint32 int_240880;
extern uint32 int_2408c4;
extern uint32 int_2408dc;
extern uint32 menu_draw_int_240938;
extern uint32 int_240940;
extern uint32 menu_draw_int_240944;
extern uint32 int_240980;
extern uint32 movement_int_2409a4;
extern uint32 int_2409f4;
extern uint32 int_240a0c;
extern uint32 menu_draw_int_240a34;
extern uint32 int_240a70;
extern uint32 menu_draw_int_240a84;
extern uint32 int_240a88;
extern uint32 int_240af0;
extern uint32 int_240b08;
extern uint32 menu_draw_int_240b14;
extern uint128 menu_draw_block_240b80;
extern uint64 menu_draw_long_240ba0;
extern uint128 block_240d40;
extern uint128 menu_draw_block_240f40;
extern uint64 menu_draw_long_240f60;
extern uint64 menu_draw_long_2416c0;
extern uint128 menu_draw_block_2417d0;
extern uint128 menu_draw_block_2418d0;
extern uint128 menu_draw_block_241b60;
extern uint64 menu_draw_long_241ce0;
extern uint64 menu_draw_long_241ec0;
extern uint128 menu_draw_block_241ed0;
extern uint64 menu_draw_long_241ee0;
extern uint128 menu_draw_block_241ef0;
extern uint128 block_241ff0;
extern uint128 menu_draw_block_242280;
extern uint64 menu_draw_long_242320;
extern uint128 menu_draw_block_242330;
extern uint128 menu_draw_block_242430;
extern uint128 menu_draw_block_242560;
extern uint64 menu_draw_long_242570;
extern uint64 long_2426a0;
extern uint64 menu_draw_long_2426a8;
extern uint64 long_2426b0;
extern uint64 long_2426b8;
extern uint64 long_2426c8;
extern uint64 menu_draw_long_2426d0;
extern uint64 long_2426d8;
extern uint64 long_242770;
extern uint64 menu_draw_long_242778;
extern uint64 menu_draw_long_242780;
extern uint64 long_242788;
extern uint64 long_242880;
extern uint64 menu_draw_long_242888;
extern uint64 long_242890;
extern uint64 menu_draw_long_242898;
extern uint64 long_2428a0;
extern uint64 long_2428a8;
extern uint64 long_2428b0;
extern uint64 long_2429a0;
extern uint64 long_2429a8;
extern uint64 menu_draw_long_2429b0;
extern uint64 long_2429b8;
extern uint64 long_2429c0;
extern uint64 menu_draw_long_2429c8;
extern uint64 menu_draw_long_2429d0;
extern uint64 long_2429d8;
extern uint64 long_242ab0;
extern uint64 long_242ac0;
extern uint64 long_242ad0;
extern uint64 long_242ae0;
extern uint64 menu_draw_long_242ae8;
extern uint64 long_242af0;
extern uint64 long_242af8;
extern uint64 menu_draw_long_242b00;
extern uint64 long_242b08;
extern uint64 menu_draw_long_242b10;
extern uint64 menu_draw_long_242b18;
extern uint64 long_242b90;
extern uint64 long_242b98;
extern uint64 long_242ba0;
extern uint64 long_242ba8;
extern uint64 menu_draw_long_242bb0;
extern uint64 menu_draw_long_242bb8;
extern uint64 menu_draw_long_242bc0;
extern uint64 long_242bc8;
extern uint64 menu_draw_long_242bd0;
extern uint64 menu_draw_long_242bd8;
extern uint64 long_242c90;
extern uint64 long_242c98;
extern uint64 long_242ca0;
extern uint64 menu_draw_long_242ca8;
extern uint64 long_242cb0;
extern uint64 long_242cb8;
extern uint64 menu_draw_long_242cc0;
extern uint64 long_242cc8;
extern uint64 long_242d78;
extern uint64 long_242d80;
extern uint64 long_242d88;
extern uint64 long_242e60;
extern uint64 long_242e68;
extern uint64 menu_draw_long_242e70;
extern uint64 menu_draw_long_242e78;
extern uint64 long_242e80;
extern uint64 menu_draw_long_242e88;
extern uint64 long_242e90;
extern uint64 long_242e98;
extern uint64 long_242ea0;
extern uint64 menu_draw_long_242ea8;
extern uint64 menu_draw_long_242fb8;
extern uint64 menu_draw_long_242fc0;
extern uint64 menu_draw_long_242fc8;
extern uint64 menu_draw_long_242fd0;
extern uint64 menu_draw_long_242fd8;
extern uint64 menu_draw_long_242fe0;
extern uint64 long_242fe8;
extern uint64 long_242ff0;
extern uint64 long_2430e0;
extern uint64 long_2430f0;
extern uint64 long_2430f8;
extern uint64 menu_draw_long_243100;
extern uint64 menu_draw_long_243108;
extern uint64 menu_draw_long_243110;
extern uint64 menu_draw_long_243118;
extern uint64 long_243228;
extern uint64 long_243230;
extern uint64 menu_draw_long_243238;
extern uint64 menu_draw_long_243248;
extern uint64 menu_draw_long_243250;
extern uint64 long_243258;
extern uint64 menu_draw_long_243260;
extern uint64 menu_draw_long_243268;
extern uint64 menu_draw_long_243270;
extern uint64 long_243278;
extern uint64 long_243280;
extern uint64 long_243370;
extern uint64 long_243380;
extern uint64 long_243388;
extern uint64 menu_draw_long_2433a0;
extern uint64 menu_draw_long_2433a8;
extern uint64 menu_draw_long_2433b0;
extern uint64 long_2433b8;
extern uint64 long_2433c8;
extern uint64 long_2433d0;
extern uint64 menu_draw_long_2433d8;
extern uint64 long_2433e0;
extern uint64 menu_draw_long_243490;
extern uint64 long_243498;
extern uint64 menu_draw_long_2434a0;
extern uint64 menu_draw_long_2434a8;
extern uint64 long_2434b8;
extern uint64 menu_draw_long_2434c0;
extern uint64 menu_draw_long_2434c8;
extern uint64 menu_draw_long_2434d0;
extern uint64 long_243560;
extern uint64 long_243568;
extern uint64 long_243570;
extern uint64 long_243578;
extern uint64 long_243580;
extern uint64 long_243588;
extern uint64 menu_draw_long_243590;
extern uint64 long_243598;
extern uint64 menu_draw_long_2435a0;
extern uint64 menu_draw_long_2435a8;
extern uint64 long_2435b0;
extern uint64 long_2435b8;
extern uint64 long_2435c0;
extern uint64 long_2435c8;
extern uint64 long_2435d0;
extern uint64 long_2435d8;
extern uint64 long_2436a0;
extern uint64 long_2436a8;
extern uint64 long_2436b8;
extern uint64 menu_draw_long_2436c0;
extern uint64 long_2436c8;
extern uint64 long_2436d0;
extern uint64 menu_draw_long_2436d8;
extern uint64 long_2436e0;
extern uint64 menu_draw_long_2436e8;
extern uint64 menu_draw_long_2436f0;
extern uint64 long_2437a8;
extern uint64 long_2437b0;
extern uint64 long_2437b8;
extern uint64 menu_draw_long_2437c0;
extern uint64 long_2437c8;
extern uint64 long_2437d0;
extern uint64 long_2437d8;
extern uint64 menu_draw_long_2437e0;
extern uint64 long_2437e8;
extern uint64 long_2438c8;
extern uint64 long_2438d0;
extern uint64 long_2438d8;
extern uint64 long_2438e0;
extern uint64 long_2438e8;
extern uint64 long_2438f8;
extern uint64 long_243900;
extern uint64 menu_draw_long_243910;
extern uint64 long_243918;
extern uint64 long_243920;
extern uint64 menu_draw_long_243928;
extern uint64 menu_draw_long_243930;
extern uint64 menu_draw_long_243938;
extern uint64 long_2439f0;
extern uint64 menu_draw_long_2439f8;
extern uint64 menu_draw_long_243a00;
extern uint64 menu_draw_long_243a08;
extern uint64 menu_draw_long_243a10;
extern uint64 long_243a18;
extern uint64 long_243a20;
extern uint64 long_243a28;
extern uint64 online_session_long_243a30;
extern uint64 menu_draw_long_243a38;
extern uint64 long_243b38;
extern uint64 long_243b40;
extern uint64 long_243b48;
extern uint64 menu_draw_long_243b50;
extern uint64 long_243b58;
extern uint64 long_243b60;
extern uint64 long_243b70;
extern uint64 menu_draw_long_243b78;
extern uint64 long_243b80;
extern uint64 long_243b88;
extern uint64 menu_draw_long_243b90;
extern uint64 menu_draw_long_243b98;
extern uint64 long_243c48;
extern uint64 long_243c50;
extern uint64 menu_draw_long_243c68;
extern uint64 long_243c70;
extern uint64 menu_draw_long_243c78;
extern uint64 long_243c80;
extern uint64 long_243c88;
extern uint64 long_243d80;
extern uint64 menu_draw_long_243d98;
extern uint64 long_243da0;
extern uint64 long_243da8;
extern uint64 long_243db0;
extern uint64 menu_draw_long_243db8;
extern uint64 long_243dc0;
extern uint64 long_243eb8;
extern uint64 menu_draw_long_243ec0;
extern uint64 menu_draw_long_243ec8;
extern uint64 long_243ed0;
extern uint64 long_243ed8;
extern uint64 long_243ee0;
extern uint64 menu_draw_long_243ee8;
extern uint64 menu_draw_long_243ef0;
extern uint64 long_243ef8;
extern uint64 long_243f00;
extern uint64 menu_draw_long_243fd8;
extern uint64 menu_draw_long_243fe0;
extern uint64 menu_draw_long_243fe8;
extern uint64 long_243ff0;
extern uint64 menu_draw_long_243ff8;
extern uint64 menu_draw_long_244008;
extern uint64 long_2440e8;
extern uint64 long_2440f0;
extern uint64 long_2440f8;
extern uint64 menu_draw_long_244100;
extern uint64 menu_draw_long_244108;
extern uint64 menu_draw_long_244110;
extern uint64 menu_draw_long_244118;
extern uint64 menu_draw_long_244120;
extern uint64 long_244128;
extern uint64 long_244130;
extern uint64 menu_draw_long_244220;
extern uint64 long_244228;
extern uint64 menu_draw_long_244230;
extern uint64 menu_draw_long_244238;
extern uint64 menu_draw_long_244248;
extern uint64 menu_draw_long_244250;
extern uint64 menu_draw_long_2442f0;
extern uint64 long_2442f8;
extern uint64 menu_draw_long_244300;
extern uint64 long_244308;
extern uint64 menu_draw_long_244310;
extern uint64 long_244318;
extern uint64 menu_header_long_244320;
extern uint64 menu_draw_long_244328;
extern uint64 long_244330;
extern uint64 long_244338;
extern uint64 long_2443d0;
extern uint64 menu_draw_long_2443d8;
extern uint64 long_2443e0;
extern uint64 long_2443e8;
extern uint64 menu_draw_long_2443f0;
extern uint64 long_2443f8;
extern uint64 long_244400;
extern uint64 menu_draw_long_244408;
extern uint64 long_244410;
extern uint64 long_244418;
extern uint64 long_244518;
extern uint64 menu_draw_long_244520;
extern uint64 long_244528;
extern uint64 long_244530;
extern uint64 long_244538;
extern uint64 long_244540;
extern uint64 long_244548;
extern uint64 long_244550;
extern uint64 long_244558;
extern uint64 long_2445e8;
extern uint64 long_2445f8;
extern uint64 long_244600;
extern uint64 menu_draw_long_244608;
extern uint64 menu_draw_long_244610;
extern uint64 long_244618;
extern uint64 menu_draw_long_244620;
extern uint64 long_2446f0;
extern uint64 long_2446f8;
extern uint64 menu_draw_long_244700;
extern uint64 menu_draw_long_244708;
extern uint64 long_244710;
extern uint64 menu_draw_long_244718;
extern uint64 long_244720;
extern uint64 long_244730;
extern uint64 menu_draw_long_244740;
extern uint64 long_244748;
extern uint64 menu_draw_long_244750;
extern uint64 long_244758;
extern uint64 menu_draw_long_244760;
extern uint64 long_244768;
extern uint64 menu_draw_long_244810;
extern uint64 long_244818;
extern uint64 menu_draw_long_244820;
extern uint64 long_244828;
extern uint64 long_244830;
extern uint64 menu_draw_long_244838;
extern uint64 menu_draw_long_244840;
extern uint64 long_244848;
extern uint64 menu_draw_long_244850;
extern Vec256 menu_draw_block_244940;
extern Vec256 menu_draw_block_244b00;
extern Vec256 menu_draw_block_245540;
extern char a0123456789abcd_0[17];
extern uint8 data_2c4400;
extern uint128 menu_draw_block_2c4c1c;
extern uint32 menu_draw_int_2c90ec;
extern uint8 data_2c9168;
extern uint32 * data_2c9a2c;
extern uint32 int_2cb964;
extern uint32 int_2cb968;
extern uint32 menu_draw_int_2cbd88;
extern uint32 menu_draw_int_2cbd8c;
extern uint32 menu_draw_int_2cbd90;
extern uint32 menu_draw_int_2cc938;
extern uint32 menu_draw_int_2cc93c;
extern uint32 menu_draw_int_2cc94c;
extern uint8 data_2cd970;
extern int64 (*clock_gettime_function)(uint64);  // pointer to the system time function
extern uint8 data_2cec28;
extern uint8 data_2e1afc;
extern uint64 long_2e3ad0;
extern uint8 data_2ec9c0;
extern uint8 data_2ec9e0;
extern int64 long_2ed440;
extern uint8 runtime_data_2ef9a0;
extern int are_tuning_values_swapped;  // whether tuning table values are changed
extern uint8 data_2f2238;
extern uint8 data_2f2ff8;
extern int runtime_int_2f3a60;
extern char byte_2f4710;
extern uint128 menu_draw_block_2ff4c8;
extern uint8 data_30b9f8;
extern uint64 menu_draw_long_30e578;
extern Vec256 menu_draw_block_30e5e8;
extern uint128 menu_draw_block_30e610;
extern uint64 menu_draw_long_30e620;
extern uint64 menu_draw_long_30e628;
extern uint128 menu_draw_block_30e630;
extern uint64 menu_draw_long_30e648;
extern uint32 menu_draw_int_30ed80;
extern uint32 menu_draw_int_30ed84;
extern Vec256 menu_draw_block_312410;
extern Vec256 menu_draw_block_312480;
extern uint8 unk_318004;
extern uint128 menu_draw_block_318028;
extern uint64 menu_draw_long_318038;
extern uint64 menu_draw_long_318040;
extern Vec256 menu_draw_block_318140;
extern uint128 menu_draw_block_318368;
extern uint64 menu_draw_long_3183a8;
extern uint64 menu_draw_long_31a1d0;
extern uint128 menu_draw_block_31a1d8;
extern Vec256 menu_draw_block_31a238;
extern Vec256 menu_draw_block_31a5d0;
extern uint32 menu_draw_int_31b3b4;
extern Vec256 menu_draw_block_31c418;
extern Vec256 menu_draw_block_31c458;
extern uint8 data_31d648;
extern uint8 data_31d678;
extern uint8 data_31d6a8;

// ---- Settings ----
extern uint8 settings_data_22ed21;
extern char ** settings_pointer_239e70;
extern char * settings_pointer_23baf0;
extern int ** settings_pointer_23bb80;
extern char ** settings_pointer_23e030;
extern uint8 settings_pointer_23ed70;
extern uint8 settings_pointer_23fbc0;
extern char * aSaveSettingsNo;
extern char aLoadOnStart[14];
extern char * aConfigAppliedS;
extern char * aConfigSavingDR;
extern char * aPressAgainRese;
extern char * aSavedSettings;
extern char * aInteractivemap;
extern char * aDisableAllMods_0;
extern char * aEnabledMods;
extern char * aOwncolor;
extern char * aHeaderFooter;
extern char * aOpenMenuRightB;
extern char * aOpenMenuLeftBu;
extern char * aNavigation;
extern char * aEditing;
extern char * aDrivingvicesiz;
extern char * aActive;
extern char * aTrue;
extern char * aMenuHue;
extern char * aFalse;
extern char * aResetTheme;
extern char * aThemeFile;
extern char * aLanguageFile;
extern char * aLanguage;
extern char * aManage;
extern char * aOpenPhotoStudi;
extern char * aDrivingvicebac;
extern char aHeMustBeFound[17];
extern char * aDrivingflyingt;
extern char * aNotLoadedTheGa;
extern char * aConfigOpDDKeys;
extern char * aConfigOpDResD;
extern char * aLayoutCfgSaveD;
extern char * aBulletsnoslowm;
extern char * aViewcamerafov;
extern char aLoadonstart_0[13];
extern char * aLoadedOnStartR;
extern char * aLoadedRows;
extern char * aLoadingOnStart;
extern char * settings_text_25feb2;
extern char * aOpacityBoth;
extern char * aConfigJsonIsNo;
extern char * settings_text_2656ea;
extern char aChangeTheNumbe[209];
extern uint8 settings_data_27e8c0[48];
extern uint8 settings_data_2820d0[21];
extern char * aOpenMenu;
extern char aSaveSettings[17];
extern uint8 settings_data_282164[12];
extern uint32 settings_data_282170[7];
extern char * aTheme;
extern uint32 settings_data_2821c0[8];
extern char * aLeonidaDefault;
extern char * aPreview_0;
extern char * aWhite;
extern char * settings_text_282580;
extern char * aGodmode;
extern uint32 settings_data_2c73cc[6];
extern int speedometer_position_setting;  // speedometer setting, multiplied by 3
extern int speedometer_size_percent;  // speedometer setting in percent
extern int int_2ce9e8;
extern int int_2df830;
extern int is_job_save_loaded;  // set on config load, gates storm job stats use
extern int ghost_mode_stage;  // staged option mode 0 to 2 that overrides switches
extern int int_2f4808;
extern char settings_byte_2f657c;
extern int config_request_sent_at;  // clock value of the last config request
extern int config_buffer_toggle;  // flips between two buffers each request
extern int settings_int_2f6588;
extern int settings_int_2f658c;
extern int config_saved_buffer_choice;  // saved copy of a config operation value
extern int config_autosave_saved_value;  // copy of the autosave switch value
extern uint8 settings_data_2f6598;
extern int config_operation;  // pending config operation code
extern int is_config_autosave_enabled;  // value read from config, shown as settings row
extern int config_theme_value;  // theme option value, cleared on config load
extern uint8 config_status_text;  // status text of config load and save
extern Vec256 config_values_buffer;  // 32-byte block filled for saving config
extern int settings_int_2f6660;
extern uint8 * settings_data_2f6d50;
extern int config_change_seen_at;  // clock value used for elapsed time

// ---- Sky ----
extern uint8 loc_92C36;
extern uint8 loc_92C3C;
extern uint8 loc_92C44;
extern char * sky_pointer_23fb80[3];
extern int128 sky_block_240c60;
extern int128 sky_block_241a80;
extern int128 sky_block_241b50;
extern int128 sky_block_242550;
extern float sky_data_242ad8[2];
extern Vec256 block_2451c0;
extern char * aV2gFly;
extern char * aSkyGlow;
extern char * aSkyDot;
extern char * aSkyTheGameHasD;
extern char * aSkyNoFlightHeD;
extern char * aSkyPutWhereHeW;
extern char * aSkyTheFilmCuts;
extern char * aSkySongDOfDTun;
extern char * aSkySwitchS;
extern char aDownUp[10];
extern char * aSkySpark;
extern char * aNothing;
extern char * aSkyVig;
extern char * aAWallThere;
extern char * aSkyShade;
extern char aCamVehicleFirs_0[34];
extern char * aSkyNoFlightHeI;
extern char * aSkyStageDDLine;
extern char * aSkyTheStartOfT;
extern char * aSkyTheSongStoo;
extern char * aSkyNoSongOwnRa;
extern char * aSkyNoFlightThe;
extern char * aSkyTheSongIsOn;
extern char * aSkySPlaysInste;
extern char * aSkyNoSwitchGua;
extern char * aSkyNoFlightDRo;
extern char * aSkyTheFlightIs;
extern uint8 sky_data_277e10[20];
extern int flight_song_volume;  // percent value of the sky flight song, 100 is full
extern int radio_last_change_frame;  // frame of the last radio change
extern int is_custom_camera_view_active;  // whether a menu camera view is running
extern int sky_flight_stage[];  // stage number of the sky switch flight
extern int sky_flight_variant;  // random variant number of the sky flight
extern char is_game_clock_overridden;  // set while the sky flight controls the clock
extern char is_sky_camera_updating;  // set by the camera during the sky flight
extern char sky_byte_2d889e;
extern int sky_int_2d88a0;
extern int sky_flight_elapsed_seconds;  // float time of the sky flight
extern int sky_flight_end_time;  // total float duration of the sky flight
extern int sky_stage_start_frame;  // frame at which the flight stage began
extern int sky_int_2d88b4;
extern int sky_int_2d88b8;
extern int sky_int_2d88c0;
extern int sky_int_2d88c4;
extern int64 sky_long_2d88e0;
extern int sky_int_2d88e8;
extern Vec256 sky_flight_path_start;  // block of start position and path values
extern Vec256 sky_flight_path_end;  // block of target position and path values
extern int64 sky_long_2d8eb4;
extern int sky_int_2d8ebc;
extern int64 sky_long_2e0cc0;
extern int sky_int_2e0cc8;
extern int int_2e0ccc;
extern char sky_byte_2e0ce0;
extern char sky_byte_2e0ce1;
extern char sky_byte_2e0ce2;
extern int128 sky_block_2e0ce8;
extern int64 sky_long_2e0cf8;
extern int sky_int_2e0d00;
extern int sky_int_2e0d04;
extern int64 sky_long_2e0d08;
extern int sky_int_2e0d10;
extern int sky_int_2e0d14;
extern char sky_byte_2e0d18;
extern int16 sky_short_2e0d19;
extern char sky_byte_2e0d1b;
extern char sky_byte_2e0d1c;
extern int sky_int_2eba50;
extern int sky_int_2eba58;
extern char sky_byte_2eba5c;
extern int screen_effect_handle;  // handle of the running screen effect
extern int128 sky_block_2eba68;
extern int sky_int_2eba7c;
extern int64 sky_long_2eba90;
extern int sky_int_2eba98;
extern Vec256 sky_block_2eba9c;
extern int64 sky_long_2ebac8;
extern int64 flight_song_track_list;  // track list of the flight song
extern int sky_int_2ebad8;
extern int sky_int_2ebadc;
extern int flight_song_position_ms;  // play position of the flight song
extern int sky_int_2ebae4;

// ---- Spooner ----
extern uint64 spooner_data_222620[4];
extern int128 spooner_block_240c80;
extern int128 spooner_block_2414d0;
extern uint8 spooner_data_242180;
extern int128 spooner_block_242350;
extern uint8 spooner_data_2423e0;
extern int16 spooner_data_242760[4];
extern uint32 spooner_data_243ea8[2];
extern float data_244210[2];
extern uint8 spooner_data_244508;
extern Vec256 spooner_block_244a80;
extern char * aSpoBuiltXButNo;
extern char * aOutOfMemory;
extern char * aSpoSIdXQURecXF;
extern char * aSpoNoModelX;
extern char * aTheGameHasNoRo;
extern char * aItIsInTheSpoon;
extern char * aNoGroundBelow;
extern char * aSpoSubXXResUXL;
extern char * aSxEntryDOutfit;
extern char * aNoFreePlaceDel;
extern char * aGetInACarFirst_0;
extern char * aUnloadASpooner;
extern char * aTheSpoonerHold;
extern char * aCopyARotationA;
extern char * aRecent;
extern char * aEdit;
extern char * aAMissionNeedsI;
extern char * aSomebodyYouNee;
extern char * aYouAreSittingI;
extern char * aSpmLandBesideI;
extern char * aTheGameNeverCr;
extern char * aNothingSpawned_0;
extern char * aNothingSpawned_1;
extern char * aUnknownObject;
extern char * aSxSaveKindDDEn;
extern char * aFavouriteObjec;
extern char * aSpmTakeSTheMap;
extern char * aSxPedXWearsIts;
extern char * aACopyStandsInI;
extern char * aScaleCollision;
extern char * aSpmSDDSDistDCm;
extern char * aSpmCancelS;
extern char * aSpmGivenBackDD;
extern char * aSpmPutAtDDDRot;
extern char * aSpmPlaceSAtDDD;
extern char * aSpmOnFreeCamS;
extern char * aOutfitsBusyFor;
extern char * aFileError;
extern char * aDoor;
extern char * aInTheAir;
extern char * aTooFarAwayFlyN;
extern char * aNeedsTheLoader;
extern char * aRenameFailedRe;
extern char * aPickup;
extern char * aNothingToAttac;
extern char aNothingToUndo[16];
extern char * aRedo;
extern char * aTheGameRefused_7;
extern char * aUnknownPerson;
extern char * aWasOn;
extern char * aAimAtTheThingI;
extern char * aTurnedOn;
extern char * aSpmSDSDBackDOn;
extern char * aTheFileListCha;
extern char * aUndoneTheGameH;
extern char * aTheGameHasItAg;
extern char * aCopyingPressAg;
extern char * aNothingToDoAga;
extern char * aDoneAgain;
extern char * aLeaveTheVehicl_0;
extern char * aFrozen;
extern char * aAnOldSlotCanno;
extern char * aUnknownAnimal;
extern char * aUndonePutBack;
extern char * aUndoneItIsBack;
extern char * aWaiting;
extern char * aStillLoading;
extern char * aStashBag;
extern char * aSpmOff;
extern char aUnfreeze[9];
extern char * aNothingToSave;
extern char * aNameAlreadyInU;
extern char * aItIsInUse;
extern char * aThatObjectCanT;
extern char * aUndoneTheNewOb;
extern char * aTheObjectIsGon;
extern char * aSpmWhatWasInTh;
extern char * aThatOneHangsOn;
extern char * aTheSpoonerCann;
extern char * aTooManyThingsR;
extern char * aSxEntryDAnimat;
extern char * aPageOrPlayerCh;
extern char * aUnknownVehicle;
extern char * aItSitsInAVehic_0;
extern char * aItSitsInAVehic;
extern char * aSpoonerMode;
extern char * aInItsPlace;
extern char * aModelNotFound;
extern char * aSpmLand;
extern char * aNotAModelOfThi;
extern char * aThisModelIsNot;
extern char * aNoSlotsSaved;
extern char * aTheCopyIsDelet;
extern char * aDeleted;
extern char * aSxDTrailerLink;
extern char aConsCarryXTheP[39];
extern char * aBusyFor10SSave;
extern char * aSxEntryDModelX;
extern char * aNothingFromThe;
extern char * aRotationAndSiz;
extern char * aThisVehicleCan;
extern char * aSxEntryDItsPar;
extern char * aAttached;
extern char * aDetached;
extern char * aSpmOffTheFreeC;
extern char * aLoaderUpdateNe_1;
extern char * aSpoonerMapUnlo;
extern char * aSpoModelXNever;
extern char * aSafeKeypad;
extern char * aItIsDead;
extern char * aSpmSDD;
extern char * aSpmTakeSDD;
extern char * aSpBagUOutD;
extern char * aSxUnloadDRemov;
extern char * aSpoDupOnTheOri;
extern char * aSpoPoolXUsedUU;
extern char * aSpmChooseListD;
extern char * aSpoSentXIdXBag;
extern char * aSxEntryDScenar;
extern char * aSpoRequestFail;
extern char * aCxmlOpDKindDRe;
extern char * aSpmCopyPutAtDD;
extern char * aSpmAttachDDToD;
extern char * aSpoQueueFullDD;
extern char * aCxmlLoadKindDM;
extern char * aSxLoadKindDDEn;
extern char * aItBelongsToVi2;
extern char * aSpoonerXml;
extern char aDoYouBelieve[16];
extern char * aAddedToMyFavor;
extern char * aFiles;
extern char * aStillInUse;
extern char * aSpawned;
extern char * aMapUnloaded;
extern char * aFilesBadOnesLo;
extern char * aTrailerNotCoup;
extern char * aSomeScenariosC;
extern char * aCopying;
extern char * aLoading;
extern char * aSxPedXNoRoomFo;
extern char * aSxKindDLoadedD;
extern char * aHidden;
extern char * aSpawnQueueFull_0;
extern char * aForGood;
extern char * aSpoGotXTypeDFU;
extern char * aSpmRemoveSS;
extern char * aSpmDeleteDDS;
extern char * aStashBag_0;
extern char * aOutfitSlot;
extern char * aGarageSlot;
extern char * aProp;
extern char * aVehicle;
extern char * aProp_0;
extern char * aVehicle_0;
extern char * aPed_0;
extern uint8 * data_265828;
extern uint32 spooner_data_272740[8];
extern uint8 spooner_data_272760;
extern char data_2792d0[592];
extern uint8 data_279520;
extern uint16 spooner_data_279890[16];
extern uint8 spooner_data_2798cb[9];
extern int128 spooner_block_2798d4;
extern uint8 spooner_data_2798f0;
extern uint8 spooner_data_279900;
extern int16 spooner_data_279940[8];
extern uint8 spooner_data_27d70a[6];
extern uint8 spooner_data_27d710;
extern uint8 data_27e408;
extern int selected_catalog_category;  // category number of the open catalog page
extern int int_2c9a38;
extern int ped_model_picker_choice;  // ped model number picked for a ped action
extern char is_spooner_first_setup;  // set from a spooner setting when the mode starts
extern char spooner_byte_2cad79;
extern char spooner_byte_2cad7a;
extern char is_spooner_property_changed;  // set when the edited object differs
extern char spooner_byte_2cad7c;
extern int spooner_catalog_item_index;  // selected item in the spooner catalog
extern int spooner_catalog_page_offset;  // second catalog position, reset on category change
extern int recent_model_count;  // number of recently used models
extern int spooner_move_mode;  // placement mode used when moving an entity
extern int spooner_rotation_mode;  // one of four choices cycled in the spooner
extern int spooner_selected_record_index;  // index of the selected entity record
extern int spooner_speed_step;  // which of five move speeds is chosen
extern int spooner_snap_mode;  // one of three choices cycled in the spooner
extern int64 edit_start_position_xy;  // saved x and y before an object edit
extern int edit_start_position_z;  // saved third value before an object edit
extern int edit_start_flags;  // saved small value before an object edit
extern int spooner_int_2cadb0;
extern int64 spooner_long_2cadb8;
extern int64 undo_history_position;  // head of the undo ring and redo count
extern int undo_history_count;  // number of entries that can be undone
extern int64 spooner_carried_entity;  // handle of the entity held in the spooner
extern int64 spooner_long_2cadd8;
extern int spooner_property_index;  // property row being changed on the object
extern int removal_block_reason_code;  // why the aimed entity may not be removed
extern int has_spooner_carried_entity;  // whether an entity is held in the spooner
extern int spooner_int_2cadec;
extern int128 highlighted_entity_handle;  // handle of the entity highlighted in the spooner
extern int128 selected_entity_handle;  // handle of the selected spooner entity
extern int128 previous_selected_entity;  // copy of the earlier selected entity handle
extern int64 spooner_long_2cae20;
extern int spooner_int_2cae28;
extern int64 spooner_long_2cae2c;
extern int spooner_int_2cae34;
extern int64 spooner_long_2cae38;
extern int spooner_int_2cae40;
extern int64 spooner_long_2cae44;
extern int highlighted_entity_info;  // value kept with the highlighted entity
extern int64 editor_message_text;  // message shown by the map editor
extern int aim_offset_vertical_percent;  // menu setting that scales the aim readout offset
extern int aim_offset_side_percent;  // menu setting scaling the side aim offset
extern int carry_attach_mode;  // mode used to attach the carried entity
extern int64 tracked_prop_list;  // list of tracked props, 72 bytes each
extern char is_spawn_request_busy;  // set when a ped or object spawn is under way
extern int is_spawn_request_pending;  // switch that holds back other spawns
extern int64 spawn_queue_state;  // data of queued spawn requests
extern int is_garage_spawn_pending;  // set while a garage car spawn is waiting
extern int int_2e0e14;
extern Vec256 teleport_selected_entry_data;  // data of the picked teleport entry
extern int selected_spooner_list;  // which object list the selection is in
extern int64 bodyguard_handles;  // handles of the bodyguards, 16 bytes each
extern int selected_spooner_index;  // index of the selected bodyguard or object
extern int64 saved_list_header;  // header with counts of a saved list
extern char spooner_byte_2e1db3;
extern int scaled_bodyguard_mask;  // bit mask of spooner peds remembered for scaling
extern int scale_target_ring_position;  // position in the ring of 32 scale targets
extern int64 spawned_entity_handles;  // handles of spawned entities, 16 bytes each
extern uint8 tracked_spawn_slots;  // spawn slot records, 24 bytes each
extern uint8 spooner_data_2e2be8;
extern uint128 * spawned_ped_handles;  // handles of the spawned peds
extern int64 spawn_placement_data;  // placement data used for spawned entities
extern int is_placement_alternate_mode;  // switch that changes the placement state number
extern int int_2e2d78;
extern int int_2e2d7c;
extern int64 held_entity_states;  // saved state of held entities, 24 bytes each
extern int held_entity_count;  // number of held entity states
extern int ped_toggle_choice;  // toggle choice applied to entities
extern int64 follow_anchor_position_xy;  // x and y of the point the followers keep to
extern int follow_anchor_position_z;  // height of the point the followers keep to
extern int follow_anchor_heading;  // heading of the point the followers keep to
extern int int_2e34b0;
extern int int_2e34b4;
extern int64 effect_entity_lists;  // entity lists, 2056 bytes each
extern int listed_object_count;  // number of listed objects
extern int listed_saved_object_count;  // number of entries from the second range
extern int64 listed_object_records;  // listed objects, 40 bytes each
extern int64 listed_object_handles;  // handles of listed objects
extern int64 spawn_parent_table;  // table of spawned objects and their parents
extern uint8 spooner_data_2e3790;
extern int16 spooner_short_2e3800;
extern Vec256 spooner_block_2e3810;
extern Vec256 spooner_block_2e3830;
extern Vec256 spooner_block_2e3850;
extern Vec256 modified_entity_record;  // handle and state of an entity with changes
extern int64 long_2e3890;
extern int64 picked_up_entity_records;  // records of entities picked up or changed
extern int128 edited_entity_handle;  // handle of the entity being moved
extern int64 spooner_long_2e38b0;
extern int edited_entity_list;  // which list the moved entity belongs to
extern int edited_entity_index;  // index of the moved entity
extern int is_edited_entity_new;  // flag given when moving an entity starts
extern int is_edit_of_spawned_copy;  // value deciding how placement is finished
extern int placement_move_mode;  // placement mode 0 to 4 while moving
extern int is_placement_surface_locked;  // switch that keeps surface placement
extern int has_placement_surface_hit;  // whether the placement ray hit something
extern int64 placement_alpha_and_step;  // two values reset to 100 and 1 for placement
extern int placement_last_input_frame;  // frame of the last placement input
extern int grab_offset_x;  // x share of the offset taken when grabbing
extern int grab_offset_y;  // y share of the offset taken when grabbing
extern int grab_offset_z;  // z share of the offset taken when grabbing
extern int held_object_distance;  // distance of the held object from the camera
extern int placement_surface_normal_value;  // float checked against zero when placing
extern int held_object_height_offset;  // height offset of the held object
extern int64 spooner_long_2e38f8;
extern int placement_base_height;  // height of the object minus offsets
extern int64 placement_position_xy;  // x and y of the placed object
extern int placement_position_z;  // height of the placed object
extern int64 placement_start_position_xy;  // x and y where placing started
extern int spooner_int_2e3918;
extern int64 placement_rotation_pair;  // two rotation values changed while placing
extern int placement_rotation_yaw;  // turn angle changed while placing
extern int64 placement_scale_values;  // scale or rotation pair of the placed object
extern int placement_third_value;  // third value of the placed object
extern int placement_zoom_value;  // float shrunk and grown while placing
extern uint8 current_undo_entry;  // undo entry of the edit in progress
extern int64 spooner_long_2e3958;
extern int64 edited_entity_original_state;  // state of the object before moving it
extern int edited_entity_original_height;  // height of the object before moving it
extern int64 spooner_long_2e396c;
extern int spooner_int_2e3974;
extern int16 edited_entity_original_flags;  // short value of the object before editing
extern char placement_option_bits;  // option bits of the placed object
extern int128 spooner_block_2e397c;
extern int spooner_int_2e3998;
extern char spooner_byte_2e39b4;
extern char spooner_byte_2e39b8;
extern uint8 spooner_data_2e39b9;
extern int tracked_slot_used_mask;  // bits of used spawn slots
extern char object_slot_used_mask;  // bits of used object slots
extern int64 long_2e39f0;
extern int is_collision_scale_kept;  // set while scaled collision must stay
extern int spooner_slot_cursor;  // rotating index of the next object slot, masked to 32
extern int64 spawned_entity_list;  // pointer to list of spawned entity handles
extern int int_2ed2e8;
extern uint8 spawned_history_entries[176];  // two bytes per row: used mark and slot
extern Vec256 spooner_held_entity;  // entity handle currently held in the spooner
extern int int_2ed3c0;
extern int int_2ed3c8;
extern int128 block_2ed3e0;
extern int int_2ed3f0;
extern int is_spooner_mode_on;  // nonzero while object spooner mode is active
extern int is_spooner_edit_button_down;  // pad bit 17, cleared when a page opens
extern int int_2ed400;
extern int64 spooner_saved_game_values;  // game value copied, then partly overwritten
extern int int_2ed438;
extern char is_catalog_selection_changed;  // set when the catalog selection is stepped
extern int64 long_2ed450;
extern int64 long_2ed498;
extern int int_2ed4a0;
extern int64 spooner_catalog_items;  // pointer to 40-byte object name records
extern int64 spooner_history_block;  // pointer to recent models and undo entries
extern int64 last_aimed_entity;  // entity handle taken from aim, cleared on property change
extern int64 spooner_long_2ed538;
extern int64 spooner_pending_input_bits;  // atomic bit set of queued spooner actions
extern int128 last_edited_entity;  // entity handle of the last spooner edit
extern int last_edit_slot_index;  // slot index of the last edit
extern int last_edit_slot_generation;  // second key of the last edited slot
extern int last_edit_kind;  // kind code of the last remembered edit
extern int64 spooner_long_2ed570;
extern int spooner_int_2ed578;
extern int spooner_int_2ed57c;
extern uint8 entity_display_name_buffer;  // returned text buffer for an entity name
extern int int_2ed5b0;
extern int is_spooner_selection_dirty;  // set when an object is selected, frozen or restored
extern int128 selected_spooner_entity;  // entity handle selected in the spooner
extern int int_2ed690;
extern int int_2ed694;
extern int int_2ed698;
extern int aim_offset_base_value;  // subtracted from aim offset in hundredths
extern int int_2ed6a0;
extern int int_2ed6a4;
extern int aim_offset_readout_value;  // aim offset in hundredths shown to the user
extern int int_2ed6ac;
extern char byte_2ed6bc;
extern int int_2ed6c8;
extern int128 held_edit_entity;  // entity handle of the edit being held
extern uint8 spooner_data_2ed780;
extern uint64 * spooner_data_2ed7a8;
extern uint64 * spooner_data_2ed7c4;
extern int held_edit_slot_index;  // slot index of the held edit
extern int held_edit_slot_generation;  // second key of the held edit slot
extern int64 long_2ed840[];
extern int int_2ed850;
extern int bound_scratch_used_bytes;  // running offset of the bounds scratch allocator
extern int64 entity_extra_value_table;  // pointer to per-entity extra values
extern int64 long_2ed860;
extern int int_2ed86c;
extern int int_2ed870;
extern int is_aim_offset_readout_on;  // nonzero shows and updates the aim offset readout
extern int is_spooner_fast_move;  // toggle choosing between two move speeds
extern int is_camera_jump_requested;  // flag to move free camera to next spawned object
extern int spooner_double_buffer_index;  // low bit selects which 224-byte record to write
extern int int_2ed904;
extern int spooner_camera_switch_state;  // state of a spooner step tied to a changed value
extern int spooner_int_2ed90c;
extern int spooner_saved_view_value;  // copy of a game value to detect changes
extern int128 spooner_pending_entity;  // entity handle compared with current vehicle
extern int128 spooner_marker_position;  // position passed to a native in spooner mode
extern uint8 spooner_state_records;  // two 224-byte records cleared in turn
extern int64 garage_file_io_request;  // pointer to shared request block for file io
extern int64 long_2edb48;
extern int int_2edb50;
extern int is_protection_detail_enabled;  // nonzero while a ped option with guards is on
extern int protection_target_player;  // chosen player index, negative means none
extern int spawn_file_operation;  // pending kind of spawn file work
extern int spawn_file_chosen_slot;  // slot value picked from menu
extern Vec256 spawn_file_name_text;  // 32-byte record of the chosen spawn file
extern Vec256 spawn_file_entry_record;  // 32-byte record copied from the file list
extern char * spooner_data_2f3008;
extern int64 long_2f3028;
extern int spawn_file_load_step;  // nonzero while a spawn file is loading
extern int spawn_file_state;  // state code of the file operation
extern int int_2f3040;
extern int int_2f3044;
extern int int_2f3048;
extern int spawn_file_delete_step;  // nonzero while another file step runs
extern int spawn_file_slot_cursor;  // position used to find the next used slot
extern int int_2f3054;
extern int64 spawn_file_list_data;  // pointer to the spawn file list block
extern int128 block_2f36d0;
extern int int_2f4bd4;
extern int spawn_file_page_id;  // page of the spawn file list
extern uint8 spawn_file_status_text;  // status text of spawn file loading
extern uint8 spooner_data_2ffee8;
extern int spooner_int_2ffef0;
extern int spooner_int_2fff00;
extern int spawn_file_loaded_at;  // clock value of a file load step
extern int128 spawn_file_loaded_entity;  // entity handle from the loading step
extern int spawn_file_loaded_page;  // page id saved for comparison
extern int16 spawn_file_load_flags;  // two bytes set when a spawn file loads
extern int spawn_file_menu_generation;  // page open count saved when file work started
extern int menu_page_open_count;  // incremented each time a menu page opens
extern int128 spawn_file_tracked_entity;  // entity handle compared during loading
extern int spooner_int_2fff40;
extern int spooner_int_2fff44;

// ---- Teleport ----
extern char * aTpLandDDDVehDS;
extern char * aSetAWaypointOn;
extern char * aNothingInSight_0;
extern char * aNoPlayer;
extern char * aTpTrailerChain;
extern char * aTpToDDProbeDHo;
extern char * aTpxmlOpDResDND;
extern char * aLocations;
extern char * aLocationsBadFi;
extern char teleport_data_271100[336];
extern uint8 teleport_data_281730;
extern int64 long_2ca1bc;
extern int128 teleport_state;  // state of the running teleport, 0 when none
extern int int_2df7a0;
extern int int_2df7a4;
extern int int_2df7a8;
extern int scene_load_handle;  // handle of the requested scene load
extern int64 teleport_probe_state;  // ground probe values of the teleport
extern int int_2df7b8;
extern int int_2df7bc;
extern int64 teleport_target_xy;  // x and y of the teleport target
extern int128 teleport_heading_values;  // heading values of the teleport
extern int64 teleport_extra_value;  // extra float given to the teleport
extern int int_2df7e0;
extern int128 block_2df7f0;
extern int128 teleport_preview_entity;  // handle of the preview entity to delete
extern int64 long_2df810;
extern int int_2df818;
extern uint128 teleport_data_2df81c;
extern int teleport_int_2df82c;
extern int teleport_file_request;  // pending teleport list file operation
extern int64 long_2e0e1c;
extern int64 teleport_file_data;  // loaded data of the teleport list file
extern int trailer_chain_entities[];  // vehicle and trailers moved together
extern int64 teleport_long_2e2338;
extern int64 teleport_long_2e2340;
extern uint8 teleport_data_2e2348;
extern uint8 teleport_data_2e2388;
extern int int_2e23bc;
extern int teleport_int_2e23c0;
extern int teleport_int_2e23c4;
extern int int_2e23c8;
extern int int_2e23cc;
extern uint8 teleport_data_2ebae8;
extern int teleport_int_2ebaf0;
extern uint8 teleport_data_2ebb00;
extern int load_scene_started_at;  // clock value saved when a load scene finishes
extern int teleport_int_2edb14;
extern int is_destination_from_waypoint;  // nonzero makes destination use the waypoint
extern int int_2f3ae4;
extern int int_2f3ae8;

// ---- Television ----
extern char * aPauseMenu;
extern char * aTvt5sAudioFram;
extern char * aKeepTheMenuOpe;
extern char * aTvtTvXChannelD;
extern char * aAirplayCommand;
extern char aHudMap[10];
extern char * aStandNearATvTh;
extern char * aLeonidaM3uOn;
extern char aHomeScreen[12];
extern char * aL2AtTvRightAft;
extern char * aNobodyListenin;
extern char * aTvtMovieAudioT;
extern char * aTvtOffUTvSBack;
extern char * aTvtOurRecordXE;
extern char * aTvtMovieAudioR;
extern char * aNews;
extern char * aInfo;
extern char * aShowDest;
extern char * aBrndWzl;
extern char * aBrndVl;
extern char * aBrndMega;
extern char * aTvtOurRecordXT;
extern char * aTvtTvXBackToTh;
extern char * aTvtTvXTakenCli;
extern char * aRvSOpenItsPaus;
extern char * aNewsWiadomInfo;
extern uint32 television_data_281a50[13];
extern int64 current_media_page_state;  // kind of media list page shown
extern int selected_media_folder;  // index of the media entry whose list is open
extern uint32 * data_2c9a60;
extern int int_2ebca8;
extern int64 media_list_table;  // media entries, 32 bytes each
extern int64 long_2ebce0;
extern int64 television_shared_data;  // pointer to television channel data
extern int television_station_index;  // station id whose data is read
extern int int_2f2ed4;
extern int64 long_2f2f60;
extern int int_2f2f68;
extern int channel_filter_kind;  // chooses which channels are listed
extern char is_tv_takeover_active;  // set when the takeover of screens succeeded
extern char is_screen_video_wanted;  // set while screens should show pictures
extern int television_int_3025a8;
extern int64 movie_audio_context;  // pointer to the movie audio state
extern int is_tv_takeover_pending;  // nonzero while the takeover is running
extern char tv_current_buffer_index;  // screen texture buffer index in use
extern uint64 tv_texture_views[4];  // array of view pointers, unused ones freed
extern uint8 tv_screen_match_table;  // records matched by key in takeover update
extern int television_int_302660;
extern uint8 tv_screen_slots[192];  // records of screens with active flag and order
extern int tv_slot_refreshed_at;  // clock value of the last screen update
extern char byte_302734;
extern char byte_302735;
extern char television_byte_302736;
extern char television_byte_302737;
extern uint8 television_data_302740;
extern int64 movie_audio_fill_callback;  // address of fill_tv_audio_frames
extern int64 television_long_302840;
extern int television_int_302848;
extern int television_int_30284c;
extern int television_int_302850;

// ---- Text ----
extern char aClip0x[8];
extern char aFemale[7];
extern char * aKm;
extern char aM_0[3];
extern char aStormTrack[12];
extern char a0123456789abcd_1[17];
extern char * aLt;
extern char aGt_0[6];
extern char * aAmp;
extern char log_text_25fead[5];
extern char menu_draw_text_25feb5[3];
extern char aFontLetterspac[22];
extern uint8 text_data_2df4a0;
extern uint8 text_data_2df4e0;
extern uint8 text_data_2df4fc;

// ---- Themes ----
extern uint8 themes_data_2401cc[4];
extern uint32 themes_data_240ce0[4];
extern char * aThemeReset;
extern char * aThemePresetS;
extern char * aDataLeonidaCon_3;
extern char * aThemeSaveAckD;
extern char * aThemeGuiD;
extern char * aThemeSaveD;
extern char * aThemeFileD;
extern char * aOpenPhotoStudi_1;
extern uint8 themes_data_266580;
extern uint32 data_2665a0[112];
extern uint8 themes_data_266760[48];
extern uint8 data_2798b0;
extern uint32 themes_data_27a110[8];
extern uint32 themes_data_27cce0[40];
extern uint32 themes_data_27df00[22];
extern uint8 data_27f5d0[112];
extern char * aLeonidaDefault_0;
extern int16 data_2c0380[1104];
extern uint8 themes_data_2c12b0;
extern uint8 themes_data_2c1780;
extern uint32 data_2c17d0[532];
extern uint8 themes_data_2c3d00[320];
extern uint32 themes_data_2c3e40[64];
extern uint8 themes_data_2c3f40[216];
extern uint8 themes_data_2c40a0;
extern uint32 themes_data_2c4140[2];
extern uint8 themes_data_2c4148;
extern int color_picker_target;  // which color list or theme is open
extern int themes_int_2cd2c4;
extern int theme_override_entry;  // packed theme id override
extern int menu_sub_tab_index;  // tab of the page used for item and theme groups
extern int64 long_2d4450;
extern uint8 indexed_color_bytes[40];  // byte table of colors by index
extern int theme_accent_setting;  // theme value used to shift the accent colour
extern int header_picture_load_states[];  // load state per theme picture, 2 ready
extern int int_2f5304;
extern char byte_2f532c;
extern int themes_int_2f6a40;
extern int int_2f6d44;
extern int theme_color_edit_value;  // colour row bound value compared on sync
extern int theme_flag_edit_value;  // flag bit value edited for a theme
extern int color_edit_red;  // red channel of the edited colour
extern int color_edit_green;  // green channel of the edited colour
extern int color_edit_blue;  // blue channel of the edited colour
extern int color_edit_alpha;  // alpha channel of the edited colour
extern int theme_apply_due_at;  // clock value when delayed theme apply runs
extern int theme_save_state;  // state code of saving the theme file
extern int is_theme_picture_change_pending;  // blocks a new theme picture until loaded
extern int theme_picture_requested_index;  // requested theme picture index plus one
extern int themes_int_303218;
extern int64 themes_long_3038f8;
extern uint32 gui_preset_values[115];  // preset colour and style values of the theme

// ---- Time Effects ----
extern float data_240c30[4];
extern int forced_time_scale;  // time scale forced by the menu, 0 when none
extern int slow_motion_level;  // index into four time scale values

// ---- Vehicle Paint ----
extern uint8 vehicle_paint_data_2250b0;
extern int128 block_2420a0;
extern uint8 vehicle_paint_data_245100;
extern Vec256 vehicle_paint_block_245260;
extern char * aRwheelLogoSlot_0;
extern char * aPlateSGlyphsXX;
extern char * aRwheelLogoXX;
extern char * aLoseTheCopsFir;
extern char * aPutItsOwnPlate;
extern char * aItHasPartsOfAn;
extern char * aNotUnlockedInT;
extern char aTheGameS[11];
extern char * aRwheelLogoSlot;
extern char * aRwheelRegistra;
extern char aSlower[7];
extern char * aNotDuringAMiss;
extern char * aFinishCoatrezM;
extern char * aRegisterPartXO;
extern char aLowerRaise[14];
extern char * aIncrease;
extern char * aDecrease;
extern char * aGoneUnloadedNo;
extern char * aRwheelSlotXHol;
extern char * aNone_0;
extern char * aTheGameRegiste;
extern char * aFitted;
extern char * aThisVehicleIsW;
extern char aTvtViewDXFreed[22];
extern char * aPlateWasSFontD;
extern char aLightTintFront[18];
extern char aLightTintRear[17];
extern char * aWeapondecoMate_1;
extern char * aCmnStatmod;
extern char aPsa[5];
extern char * aRefused_0;
extern char * aDroppedGameS;
extern char * aRwheelKeyXRegi;
extern char * aRwheelKeyXWait;
extern char * aLiverySplitDLi;
extern uint32 data_2682e0[24];
extern uint32 data_271510[8];
extern uint8 vehicle_paint_data_271530;
extern uint8 vehicle_paint_data_271570;
extern uint16 data_271590[496];
extern uint32 vehicle_paint_data_271970[573];
extern uint8 data_272264;
extern uint16 vehicle_paint_data_2725f0[136];
extern uint8 data_272720[32];
extern uint8 data_272eb0[48];
extern uint8 vehicle_paint_data_27a134;
extern uint8 vehicle_paint_data_27a570;
extern uint8 vehicle_paint_data_27a960;
extern uint8 vehicle_paint_data_27aa10;
extern uint32 data_27b260[8];
extern char aRims[5];
extern uint32 vehicle_paint_data_2819b0[8];
extern uint32 vehicle_paint_data_2819d0[6];
extern uint32 vehicle_paint_data_2819e8[3];
extern uint8 vehicle_paint_data_2819f4;
extern uint8 vehicle_paint_data_281a00[24];
extern uint8 vehicle_paint_data_282600;
extern char aAbstract80sgeo[26];
extern char * aNone_1;
extern uint8 vehicle_paint_data_2c0f48;
extern uint8 vehicle_paint_data_2c0f4e;
extern char * aSuspension;
extern uint8 vehicle_paint_data_2c0fb0;
extern uint8 vehicle_paint_data_2c10e0;
extern uint8 vehicle_paint_data_2c1190;
extern uint8 vehicle_paint_data_2c11a8;
extern uint8 vehicle_paint_data_2c11c0;
extern uint8 vehicle_paint_data_2c1270;
extern int vehicle_paint_int_2df6e0;
extern int64 original_part_vehicle;  // vehicle handle the original parts belong to
extern int64 vehicle_paint_long_2efdc0;
extern int remembered_part_count;  // number of original parts stored
extern int is_sticker_split_enabled;  // whether liveries and stickers are listed apart
extern int vehicle_paint_int_2eff24;
extern char is_texture_update_pending;  // set by radio or wheel logo texture code

// ---- Vehicle Spawn ----
extern int128 vehicle_spawn_block_2417f0;
extern float vehicle_spawn_data_243708[2];
extern uint8 vehicle_spawn_data_244860;
extern char * aNokeyDCarXLock;
extern char * aVehSwapRetired;
extern char * aVehSwapSeatedI;
extern char * aVehSwapUnconfi;
extern char * aVehPrepareRele;
extern char * aVehCustomizedU;
extern char * aGarageSlotDTry;
extern char * aVehPrepareIdxD;
extern char * aVehPrepareReje;
extern char * aVehPrepareOccu;
extern char * aPvRemovedSBlip;
extern uint8 * data_2668f0;
extern uint32 data_267d60[72];
extern uint64 data_267e80[96];
extern uint8 vehicle_spawn_data_268240;
extern uint8 data_26eb50[3552];
extern int vehicle_spawn_int_2cb8bc;
extern uint64 forced_weapon_hash;  // weapon or model value set by menu actions
extern uint32 data_2ceca4;
extern uint32 data_2cecac;
extern uint32 vehicle_upgrade_target;  // value set when a vehicle is being customised
extern int64 prepared_vehicle_hash;  // model hash of the vehicle prepared for spawning
extern int128 prepared_vehicle_handle;  // handle of the hidden prepared vehicle
extern int64 long_2dea08;
extern int int_2dea10;
extern int is_prepared_vehicle_forced;  // switch of the vehicle preparation steps
extern int int_2dea18;
extern int64 prepared_vehicle_created_time;  // time pair noted when the vehicle was prepared
extern int64 vehicle_prepare_stage;  // stage of preparing the vehicle
extern int is_prepared_vehicle_adjusted;  // set once the prepared vehicle was adjusted
extern int prepared_with_spawn_option;  // option state the vehicle was prepared with
extern int prepared_vehicle_index;  // list index of the prepared vehicle
extern int64 prepared_position_xy;  // x and y where the vehicle was prepared
extern int prepared_heading;  // heading the vehicle was prepared with
extern int is_vehicle_preparation_allowed;  // switch that lets vehicles be prepared ahead
extern Vec256 vehicle_ready_timing;  // handle and times of the prepared vehicle
extern int64 vehicle_spawn_long_2dea78;
extern int64 spawn_mod_data;  // data of vehicle parts and pending spawn requests
extern int128 spawned_vehicle_handle;  // handle of the vehicle just spawned
extern int64 spawned_vehicle_setup_state;  // setup values of the spawned vehicle
extern int is_ufo_active;  // UFO state that stops vehicle preparation
extern int int_2deac0;
extern int int_2deac4;
extern int int_2deac8;
extern int int_2deacc;
extern int selected_vehicle_category;  // vehicle list category open, below 24
extern uint16 vehicle_index_cache[64];  // cached vehicle indices by hash
extern int128 last_spawned_vehicle;  // handle of the last spawned vehicle
extern int64 vehicle_history_list[];  // list of earlier spawned vehicles
extern int64 vehicle_spawn_long_2df728;
extern int128 vehicle_history_last_slot;  // last entry of the vehicle history
extern int64 vehicle_history_state;  // state reset with the vehicle history
extern int int_2df778;
extern int int_2df77c;
extern int is_spawn_delay_over;  // set when 90 frames passed since the last spawn
extern int vehicle_spawn_int_2e22f8;
extern int vehicle_spawn_int_2e22fc;
extern int64 long_2e2300;
extern int is_driving_ped_vehicle;  // state that stops car unlock and driving options
extern int is_passenger_ride_active;  // second state that stops car unlock and driving
extern int128 previous_vehicle_handle;  // handle of the vehicle used before
extern int128 block_2ece18;
extern int vehicle_swap_warp_at;  // clock value of the warp during a vehicle swap
extern int int_2ece2c;
extern int int_2ece30;
extern int held_weapon_hash_seen;  // value read from weapon data, checked before vehicle spawn
extern Vec256 main_loop_block_2ed000;
extern Vec256 vehicle_spawn_query_vector_one;  // 32-byte block cleared and passed to a native
extern Vec256 vehicle_spawn_block_2ed070;
extern Vec256 vehicle_spawn_block_2ed090;
extern Vec256 vehicle_spawn_block_2ed0b0;
extern Vec256 vehicle_spawn_block_2ed0d0;
extern Vec256 vehicle_spawn_query_vector_two;  // 32-byte block passed with the spawn probe native
extern Vec256 vehicle_spawn_block_2ed120;
extern Vec256 vehicle_spawn_block_2ed140;
extern int vehicle_spawn_probe_result;  // out value of a native during vehicle spawn prep
extern int vehicle_spawn_int_2ed164;
extern int vehicle_spawn_int_2ed168;
extern uint8 spawned_car_key_handles[192];  // entity handles of spawned cars with keys remembered
extern int is_car_unlock_disabled;  // nonzero restricts automatic car unlocking
extern uint8 vehicle_spawn_data_2f6540;
extern uint8 data_2f68e0[328];
extern uint8 personal_vehicle_blips;  // 24-byte records of tracked vehicles and blips

// ---- Vehicles ----
extern uint16 vehicles_data_222660[32];
extern uint8 * vehicles_pointer_222800;
extern char * pointer_224970;
extern char * vehicles_pointer_23ace0[34];
extern uint8 vehicles_data_2402ac[4];
extern uint8 vehicles_data_2402b0[4];
extern uint16 vehicles_data_240338[2];
extern uint16 vehicles_data_240ae0[2];
extern int128 vehicles_block_240d30;
extern int128 block_242250;
extern int128 vehicles_block_242340;
extern int128 block_2423f0;
extern uint8 vehicles_data_242f90[8];
extern uint8 vehicles_data_2430c0;
extern float vehicles_data_2430e8[2];
extern float vehicles_data_243288[2];
extern uint8 vehicles_data_2438a8;
extern float vehicles_data_244218[2];
extern Vec256 block_244e40;
extern uint32 vehicles_data_2451a0[8];
extern uint8 vehicles_data_2469e4;
extern char aThisFileIsEmpt[19];
extern char * aThisVehicleIsY;
extern char * aNoCarsNearby;
extern char * aRegisteredYour;
extern char * aMirrorPaintFir;
extern char * aNitroSCarX;
extern char * aVflyAirSpeedDC;
extern char * aRegisterNoAnsw;
extern char * aNoPlateDXDesig;
extern char * aStanceDDXX;
extern char * aNocontactOnIns;
extern char * aPvEntityBlipKe;
extern char * aThisPlateCanno;
extern char * aGarageSpawnOfS;
extern char * aSetAWaypointFi;
extern char * aTheTowBarStays;
extern char * aGetInACarFirst;
extern char * aRememberACarSH;
extern char * aNoFileForThisC;
extern char * aGetInAVehicleF;
extern char * aCruiseControlD;
extern char * aNR2ThrottleL2A;
extern char * aReadErrorKeptU;
extern char * aLoaderUpdateNe_2;
extern char * aFileNotReadKep;
extern char * aTheGameDidNotR;
extern char aAllPartsOnCust[73];
extern char * aPaintCarXBaseU;
extern char * aBurnoutsUValue;
extern char * aVehYears;
extern char * aMaxOutNearbyDC;
extern char * aHeavyCarLostDC;
extern char a8Cars[10];
extern char aStanceWheels[16];
extern char aResetPreviewVa[21];
extern char * aMoreLines;
extern char * aSkySpawnEndedS;
extern char * aAirWaterRoadRe;
extern char * aSpeedCapLifted;
extern char * aSpeedCapBackDM;
extern char * aGarageLeftTheL;
extern char * aPdXS;
extern char * aVflyOnS;
extern char * aHandlingFileLi;
extern char * aTheGameDidNotA;
extern char * aHover;
extern char aGroundAirWater[19];
extern char * aNotANumber;
extern char aTheGameHasNoHa_1[45];
extern char * aMarkedForThisS;
extern char aBikeRamp[10];
extern char * aTheGameGaveNoB;
extern char * aFromTheCharact;
extern char aSePedKillXStat[32];
extern char * aNoSign;
extern char aOdometerCarXYe[39];
extern char * aVflyLiftOffHei;
extern char * aVflyLandedHeig;
extern char * aPlaneUpSDCmSHD;
extern char * aPlaneDownSDCmS;
extern char * aNoTrackersWith;
extern char * aGameTaskPoolIs;
extern char * aNocontactOffVt;
extern char * aMirrorPaintEve;
extern char * aBurnoutsGameVa;
extern char aTheGameCanCras[19];
extern char * aThisFileIsTooL;
extern char * aHelperNotAnswe;
extern char * aDataLeonidaHan;
extern char * aNextCarGetsThe;
extern char * aRememberedTheH;
extern char * aHandlingOf;
extern char * aCruiseControlO;
extern char * aItsTrackerDoes;
extern char * aTooManyPartsTo;
extern char * aThisCarHasNoSu_0;
extern char * aWrite;
extern char * aCarGone;
extern char * aMoreLine;
extern char * aPlane;
extern char * aUnknownName;
extern char * aPressAgainToRe_2;
extern char * aNoNitrousOrKer;
extern char * aNoHandlingValu;
extern char * aSelectACarOrMo;
extern char * aNoVehicle;
extern char aInAVehicle[13];
extern char aDefaultPersona[25];
extern char * aVehiclePartUna;
extern char * aNoFreeGarageSp;
extern char * aVehicleNotFoun;
extern char * aTrainsCannotBe;
extern char * aThisFavouriteW;
extern char * aPersonalVehicl;
extern char aThisModelCanTB[26];
extern char * aAll8PersonalVe;
extern char * aTooLowTheLowes;
extern char * aTooHighTheHigh;
extern char aRegisterCarXDO[49];
extern char * aAnotherCarIsBe;
extern char * aPulled;
extern char * aTopSpeed_0;
extern char aThisVehicleBui[37];
extern char * aPvCoordsBlipXE;
extern char * aWarpVehXSeatD;
extern char * aVflyOffAirDCar;
extern char * aGarageSlotDSav;
extern char * aHandlingFileSS;
extern char * aOdometerCfgSRe;
extern char * aStealCarXLockD;
extern char * aGarageBankD;
extern char * aGarageLoadedCa;
extern char * aSkySpawnFlying;
extern char * aLiftDMStDBaseD;
extern char * aTrackersRemove;
extern char aGeneralHudRela[34];
extern char * aStanceNewCarXS;
extern char * aPlaneDriveFast;
extern char * aHoverR1UpL1Dow;
extern char * aNTheRoadIsRead;
extern char * aDriveInAirR1Ra;
extern char * aNoDrivingSeatH;
extern char * aTheDriverCould;
extern char * aSaving;
extern char * aPvNameXS;
extern char * aNoneWithin150M;
extern char * aMaxPerformance;
extern char * aLiftDMNoGround;
extern char * aUfoOffStD;
extern char * aCrumpleCarXSca;
extern char aRandomOutfitEv[29];
extern char menu_pages_text_264f0b[4];
extern char * aTo;
extern char * aNeon;
extern char * aOf;
extern char * aLine;
extern char * aMaxedOut;
extern char * aFolder;
extern char * aThisCarSOwn;
extern char * aLeonidaHandlin;
extern char * aAllowed;
extern char * aTrackersRemove_0;
extern char * aHandlingSaved;
extern char * aHandlingLoaded;
extern char * vehicles_text_2656c1;
extern char * aThisCarHasNoSu;
extern uint8 vehicles_data_266810;
extern uint8 vehicles_data_266824;
extern uint8 vehicles_data_266830[32];
extern uint16 vehicles_data_266850[24];
extern uint8 vehicles_data_272270;
extern uint32 vehicles_data_2722b0[208];
extern uint8 * data_27918c;
extern uint8 vehicles_data_279950;
extern float vehicles_data_27b040[2];
extern uint32 vehicles_data_27b280[128];
extern uint8 vehicles_data_27b480;
extern uint32 data_27b4c0[32];
extern uint8 vehicles_data_27e414[12];
extern uint8 vehicles_data_27e444[12];
extern uint32 vehicles_data_27e8a0[4];
extern uint8 vehicles_data_2841e0;
extern uint8 vehicles_data_2c0e28;
extern int128 vehicles_block_2c0e40;
extern uint32 vehicles_data_2c0e60[28];
extern uint8 data_2c1250;
extern int128 vehicles_block_2c1290;
extern uint32 vehicles_data_2c73f0[15];
extern char left_stick_y;  // left stick vertical byte of the pad, 128 at rest
extern int vehicle_size_percent;  // size of the vehicle in percent, 100 is normal
extern int vehicle_size_scale;  // size of the vehicle as a float factor
extern int int_2ca8d8;
extern uint8 vehicle_handling_slider_values;  // percent values of the handling sliders
extern int convoy_vehicle_choice;  // number choice used for convoy and vehicles
extern int vehicles_int_2cb154;
extern int int_2cb1f4;
extern float handling_slider_display_values[8];  // copies of the handling slider numbers
extern int vehicles_int_2cb230;
extern float handling_original_values[8];  // original float handling values for restore
extern int int_2cb888;
extern int speedometer_speed_value;  // vehicle value handed to the speedometer
extern int speedometer_gear_value;  // second vehicle value for the speedometer
extern int speedometer_rpm_fraction;  // float vehicle value for the speedometer
extern int vehicles_int_2cb95c;
extern int int_2ce8d8;
extern int vehicles_int_2ce8dc;
extern int int_2ce8e0;
extern int int_2ce8e4;
extern int int_2ce8e8;
extern int int_2ce8ec;
extern int int_2ce8f0;
extern int paint_effect_last_frame;  // frame noted by the vehicle paint update
extern int vehicles_int_2ce8f8;
extern int vehicles_int_2ce8fc;
extern int128 taxi_or_vehicle_last_position;  // position compared to see if the vehicle moved
extern int128 taxi_driver_handle;  // handle of the entity of the taxi ride
extern int64 long_2cea20;
extern int64 long_2cea30;
extern int int_2cea38;
extern int int_2cea3c;
extern int int_2cea44;
extern int int_2cea4c;
extern int taxi_ride_reason;  // value passed again when the taxi state is reset
extern int64 long_2cea54;
extern int vehicles_int_2ceca0;
extern uint32 vehicle_upgrade_context;  // data kept by the vehicle upgrade
extern int vehicles_int_2d3b8c;
extern int is_emote_wheel_enabled;  // switch for the emote wheel
extern int pressed_pad_buttons;  // button bits of the pad this frame
extern uint64 data_2d8f10[16];
extern int64 resized_vehicle;  // vehicle the size option changed
extern int128 block_2d8fa0;
extern int int_2d8fb0;
extern int64 vehicle_scale_records;  // list of scale records searched by address
extern uint8 scaled_entity_list;  // records of entities that were scaled
extern int has_pending_seat_warp;  // set when the player was warped into a seat
extern int128 vehicles_block_2d9770;
extern int int_2d9780;
extern int int_2d9784;
extern int int_2d9788;
extern int64 seat_warp_vehicle;  // vehicle the player was warped into
extern int int_2d9798;
extern int int_2d979c;
extern int int_2d97a0;
extern int64 scaled_camera_vehicle;  // vehicle value used by the camera while resized
extern int64 scaled_suspension_data;  // saved data of the scaled vehicle suspension
extern int64 scaled_suspension_owner;  // id and count of the scaled suspension
extern uint8 vehicles_data_2d97c0;
extern uint8 vehicles_data_2d97f0;
extern int vehicles_int_2d9820;
extern Vec256 scaled_suspension_originals;  // saved floats of the suspension
extern Vec256 vehicles_block_2d98f8;
extern Vec256 vehicles_block_2d9918;
extern Vec256 vehicles_block_2d9938;
extern uint8 vehicles_data_2d9960;
extern uint8 vehicle_contact_hook_table;  // replacement function table for vehicle contacts
extern int64 vehicles_long_2d9b90;
extern uint8 vehicles_data_2daea0;
extern int64 scaled_system_originals[];  // saved values of scaled vehicle systems
extern int64 scaled_system_object;  // object of the scaled attached system
extern uint8 vehicles_data_2db6f0;
extern int64 scaled_system_array_copy;  // replacement pointer array of the scaled system
extern int saved_float_value_count;  // number of original floats saved for scaling
extern int applied_system_scale;  // scale applied to attached systems
extern int is_system_array_redirected;  // whether system pointers were redirected
extern int vehicles_int_2db74c;
extern uint8 vehicles_data_2db750;
extern uint8 vehicles_data_2db758;
extern uint64 deferred_release_blocks[8];  // memory blocks waiting to be released
extern int64 original_contact_function;  // original vehicle function called by the hook
extern int vehicles_int_2de798;
extern int128 contact_hooked_vehicle_handle;  // handle of the vehicle with the contact hook
extern int64 contact_hooked_vehicle;  // vehicle whose function table was replaced
extern int64 vehicles_long_2de7b8;
extern int ped_contact_mode;  // setting 1 to 3 for how hit peds are treated
extern int vehicles_int_2de7c4;
extern uint32 contacted_ped_indices[4];  // indices of peds touched by the vehicle
extern uint32 vehicles_data_2de7e0[4];
extern int is_frame_rate_high;  // switch that doubles the wait times in frames
extern int garage_spawn_kind;  // kind value given with the garage spawn
extern int vehicle_update_sequence;  // counter raised by the vehicle update
extern int garage_spawn_request_frame;  // frame of the garage car spawn request
extern int128 long_2deae0;
extern Vec256 tracked_plate_vehicles[];  // handles of vehicles tracked for plates
extern Vec256 vehicles_block_2df600;
extern Vec256 vehicles_block_2df620;
extern Vec256 vehicles_block_2df640;
extern Vec256 vehicles_block_2df660;
extern Vec256 vehicles_block_2df680;
extern Vec256 vehicles_block_2df6a0;
extern Vec256 vehicles_block_2df6c0;
extern int is_plate_skip_current_car;  // keeps the current car from getting the queued plate
extern int64 vehicle_shared_state;  // shared data block of the current vehicle
extern int128 block_2df6f0;
extern int int_2df70c;
extern int nearby_vehicle_count;  // number of nearby vehicles listed
extern int64 nearby_vehicle_list;  // listed nearby vehicles, 24 bytes each
extern int nearby_vehicle_filter;  // choice of which nearby vehicles are listed
extern int64 picked_vehicle_handles;  // handles of the picked vehicles
extern int128 current_vehicle_handle;  // handle of the vehicle in use
extern int64 protected_vehicle_handles[];  // handles of vehicles under protection
extern int64 vehicles_long_2e3508;
extern char vehicles_byte_2e3510;
extern int int_2e3530;
extern uint8 pending_vehicle_requests;  // handles of vehicles with pending requests
extern int64 vehicle_upgrade_buffer;  // work buffer of vehicle upgrades
extern int vehicle_mod_list_mode;  // mode of listing vehicle parts
extern int vehicle_upgrade_level;  // level compared while upgrading
extern int64 vehicles_long_2e35d0;
extern int64 custom_vehicle_records;  // records of customised vehicles
extern int is_vehicle_input_locked;  // state that blocks game input for vehicles
extern int vehicle_primary_color_value;  // first color value read from the vehicle
extern int vehicle_secondary_color_value;  // second color value read from the vehicle
extern int is_vehicle_color_synced;  // switch for sending vehicle colors online
extern int int_2eb2e4;
extern int vehicle_color_effect_mode;  // mode of the vehicle color effect
extern int128 driving_zone_objects[6];  // table of oriented zone object handles
extern int128 ufo_pilot_entity;  // entity handle used by vehicle driving options
extern int int_2ed250;
extern char byte_2ed254;
extern Vec256 ufo_passenger_entities;  // handles of UFO entities cleared when turning it off
extern Vec256 ufo_craft_entity;  // entity handle of the UFO craft
extern int64 garage_file_buffer;  // pointer to buffer of saved car records
extern int garage_io_operation;  // pending kind of garage file operation
extern int garage_io_sequence;  // sequence number of the pending file request
extern int int_2edb30;
extern int garage_list_revision;  // counter bumped when garage data or status changes
extern int is_garage_file_loaded;  // set after the saved cars file was read
extern int has_unsaved_garage_changes;  // set on car save, cleared after file write
extern int garage_io_result_bits;  // low bit of finished io results
extern int garage_last_io_kind;  // kind of last garage io started
extern int64 long_2ee0e8;
extern int int_2efd88;
extern int int_2efd8c;
extern int int_2efd90;
extern int int_2efd94;
extern char byte_2efda0;
extern int vehicle_action_started_at;  // clock value used for a 30 frame delay
extern int vehicles_int_2eff58;
extern int vehicles_int_2eff5c;
extern int vehicles_int_2eff60;
extern int vehicles_int_2eff64;
extern int vehicles_int_2eff68;
extern int vehicle_door_open_bits;  // door or part bits applied to the vehicle
extern int vehicles_int_2eff74;
extern int vehicles_int_2eff78;
extern int vehicles_int_2eff7c;
extern int128 vehicles_long_2eff80;
extern int64 vehicle_wheel_value_backup;  // wheel values saved by toggle, cleared later
extern int vehicles_int_2eff98;
extern int vehicle_driving_saved_value;  // copy of vehicle value taken by both updates
extern int64 vehicle_last_handled_entity;  // vehicle handle saved by driving options
extern int vehicles_int_2effb0;
extern int vehicles_int_2effb4;
extern int vehicle_drive_mode_choice;  // option valid from 1 to 4
extern int vehicles_int_2effbc;
extern int128 stored_vehicle_handle;  // vehicle handle kept until released
extern int is_handling_reset_requested;  // set to reload handling sliders
extern int handling_loaded_model;  // value of the vehicle whose handling was read
extern int handling_applied_model;  // copy of the model whose handling was applied
extern int vehicles_int_2effdc;
extern int vehicles_int_2effe4;
extern char vehicles_byte_2effe8;
extern int vehicles_int_2efff8;
extern int vehicles_int_2efffc;
extern int vehicles_int_2f0000;
extern int vehicle_driving_entity_value;  // value read from the vehicle, saved for changes
extern int vehicles_int_2f0008;
extern int vehicles_int_2f000c;
extern uint8 vehicle_contact_records;  // table of records written by driving options
extern uint8 vehicles_data_2f0018;
extern uint8 vehicles_data_2f001d;
extern int vehicles_int_2f0190;
extern char vehicles_byte_2f0194;
extern int vehicles_int_2f0198;
extern int64 vehicles_long_2f01a0;
extern int128 vehicles_long_2f01b0;
extern int64 vehicles_long_2f01c0;
extern int vehicles_int_2f01c8;
extern int vehicles_int_2f01cc;
extern int vehicle_cycle_index;  // counter advanced through a vehicle list
extern int64 vehicle_contact_table_address;  // address of the changed contact table
extern int64 vehicles_long_2f01e0;
extern int64 vehicles_long_2f01e8;
extern int nitrous_recipe_choice;  // value stored when the nitrous recipe is set
extern int128 vehicles_long_2f0200;
extern int vehicles_int_2f0210;
extern int vehicles_int_2f0214;
extern int vehicles_int_2f0218;
extern int vehicles_int_2f021c;
extern int vehicle_drive_time_mode;  // mode value, 2 is checked in the pad hook
extern int vehicle_lift_road_height;  // road height used for vehicle lift
extern int vehicles_int_2f0228;
extern int64 vehicle_road_probe_point;  // point saved by lift code and read back
extern int vehicles_int_2f0234;
extern char vehicles_byte_2f0238;
extern int vehicles_int_2f023c;
extern int vehicles_int_2f0240;
extern uint8 oriented_zone_table[21];  // zone records with position and axes
extern uint8 vehicles_data_2f0265;
extern int128 vehicles_long_2f02e0;
extern int vehicle_lift_target_height;  // base height plus lift metres
extern int vehicles_int_2f02f4;
extern int vehicles_int_2f02f8;
extern char vehicles_byte_2f02fc;
extern char vehicles_byte_2f02fd;
extern char vehicles_byte_2f02fe;
extern int vehicles_int_2f0300;
extern int vehicle_lift_started_at;  // clock value when lift started
extern int vehicle_lift_wait_frames;  // frame counter up to 151
extern int vehicles_int_2f030c;
extern int vehicles_int_2f0310;
extern uint8 * vehicles_data_2f0320;
extern int vehicle_hint_text_buffer;  // text with button names turned into icons
extern char vehicles_byte_2f0454;
extern int128 vehicle_hint_vehicle;  // vehicle handle the hint state belongs to
extern int handling_slider_state;  // zero after reset, controls handling page rows
extern int128 vehicles_block_2f0480;
extern int vehicles_int_2f0494;
extern uint64 saved_wheel_field_values[6];  // original wheel field values kept for restore
extern uint64 saved_handling_values[8];  // original handling values kept for restore
extern float handling_base_multipliers[32];  // float table of handling values used with multipliers
extern uint8 wheel_field_changed_marks[8];  // byte per wheel field marking a saved value
extern int64 long_2f0598;
extern int128 handling_applied_vehicle;  // vehicle handle the handling was applied to
extern uint8 vehicles_data_2f05b0;
extern int128 vehicles_long_2f05d0;
extern uint8 handling_file_path_text;  // text path built with two suffixes
extern uint8 vehicles_data_2f061c;
extern uint8 handling_file_suffix_text;  // name part written into the handling path
extern uint8 * vehicles_data_2f06ac;
extern uint8 handling_export_text;  // text buffer of the handling file being written
extern uint8 vehicles_data_2f06cb;
extern int128 vehicles_long_2f16c8;
extern int128 vehicles_long_2f16d8;
extern int64 vehicles_int_2f16e8;
extern int handling_apply_started_at;  // clock value used to delay handling work
extern int vehicles_int_2f16f4;
extern int int_2f4b5c;
extern int auto_drive_mode;  // menu choice for the auto drive task
extern int auto_drive_applied_mode;  // last mode applied by the drive task
extern int cruise_control_switch;  // vehicle feature value of cruise control
extern int vehicles_int_2f546c;
extern int64 current_vehicle_state;  // pointer to shared current vehicle data
extern int cruise_control_speed_setting;  // value copied into shared vehicle state
extern int64 vehicle_feature_data;  // pointer to vehicle data with float fields
extern int int_2f548c;
extern int64 long_2f5490;
extern int64 vehicle_part_data;  // pointer to the vehicle data being changed
extern int vehicle_part_original_value;  // value read from vehicle data before change
extern int vehicle_part_changed_value;  // float value written while setting part flag
extern int vehicles_int_2f54b0;
extern int vehicles_int_2f54b4;
extern int64 long_2f5a70;
extern int is_burnout_tuning_applied;  // nonzero while original floats are replaced
extern int64 vehicles_long_2f63d8;
extern int64 burnout_float_backup;  // pointer to saved float originals
extern int vehicle_parts_keep_setting;  // nonzero enables periodic part handling
extern float vehicle_slider_values[9];  // float values of vehicle options, reset by menu
extern int vehicles_int_2f6424;
extern int vehicles_int_2f6474;
extern int vehicles_int_2f6478;
extern int vehicles_int_2f647c;
extern int vehicles_int_2f6480;
extern int vehicle_surface_effect_choice;  // option value of the vehicle surface effect
extern int speedometer_style;  // option value, 1 or 2 change behavior
extern int speedometer_unit_choice;  // value 1 or 2 used by speedometer
extern int vehicles_int_2f64a4;
extern uint8 * vehicles_data_2f64c0;
extern int start_panel_state;  // value copied as text, 1 hides the start panel
extern Vec256 vehicles_block_2f9168;
extern Vec256 vehicles_block_2f9188;
extern int64 vehicles_long_2f91a8;
extern int64 vehicles_long_2f91b0;
extern int surface_effect_last_value;  // previous value compared to detect increase
extern int is_surface_effect_engaged;  // set while the surface effect applies
extern int picker_vehicle_color_value;  // colour value of the picker with a set bit
extern int picker_vehicle_color_extra;  // second colour value of the picked vehicle
extern int picker_color_owner;  // value to check the colour belongs to current
extern int vehicle_paint_menu_choice;  // value set by a vehicle menu option
extern uint8 vehicles_data_2ff7f0;
extern int vehicles_int_2ff8a0;
extern int vehicles_int_2ff8a4;
extern int64 vehicle_paint_data_pointer;  // pointer value kept by paint update
extern Vec256 speedometer_values_block;  // vehicle values shared with the speedometer
extern int64 speedometer_extra_values;  // two values shared with the speedometer
extern int vehicles_int_2ff8d8;
extern int vehicles_int_2ff8dc;
extern int vehicles_int_2ff8e0;
extern int is_speedometer_suppressed;  // nonzero hides the speedometer
extern uint8 vehicle_file_request;  // loader file request handle for vehicles
extern int vehicles_int_2ff8f0;
extern int vehicle_file_operation;  // pending vehicle file operation, 1 special
extern int is_vehicle_file_failed;  // result flag of the file reply
extern int vehicles_int_2ff908;
extern int vehicle_file_attempted_at;  // clock value of the last file request
extern int64 vehicles_long_2ff910;
extern int64 vehicle_file_buffer_owner;  // pointer value remembered for the file data
extern int vehicle_saved_float_value;  // float saved and read back in update
extern int64 vehicle_file_data;  // pointer to file data with a magic header
extern int vehicles_int_2ff930;
extern int vehicles_int_2ff934;
extern uint8 * vehicles_data_2ff940;
extern int128 vehicle_keys_hint_entity;  // handle pair and text state for button hint
extern int vehicle_flight_throttle_value;  // float compared with a 0.35 limit
extern int64 vehicle_flight_timer;  // float time accumulated during flight
extern int vehicles_int_2ffacc;
extern int vehicles_int_2ffad0;
extern int vehicles_int_2ffad4;
extern int vehicles_int_2ffad8;
extern int vehicle_flight_started_at;  // clock value saved by vehicle flight
extern int vehicle_stick_raw_value;  // stick byte read for vehicle control
extern int16 vehicle_trigger_raw_values;  // two pad bytes read for vehicle control
extern int int_2ffae8;
extern int int_2ffaec;
extern int int_2ffaf0;
extern int vehicle_effect_timer;  // float time accumulated during vehicle update
extern int128 vehicle_last_update_entity;  // entity handle compared with the current one
extern int64 vehicle_tuning_target_entity;  // entity value remembered for tuning
extern int vehicle_tuning_original_value;  // float written back to vehicle data
extern int vehicles_int_2ffb20;
extern int64 vehicle_record_pointer;  // pointer where the vehicle handle is written
extern int vehicles_int_2ffb30;
extern int vehicles_int_2ffb34;
extern int128 vehicle_parts_entity;  // entity handle parts are applied to
extern int vehicle_part_set_values;  // part set applied to the vehicle
extern int vehicles_int_2ffb54;
extern int vehicles_int_2ffb58;
extern int vehicles_int_2ffb5c;
extern int vehicles_int_2ffb60;
extern int vehicles_int_2ffb64;
extern uint8 vehicle_part_option_records;  // 16-byte records of part options
extern int vehicles_int_2ffd70;
extern int vehicles_int_2ffd74;
extern int vehicle_part_save_state;  // state set by menu, 0 to 2
extern uint8 * vehicles_data_2ffd80;
extern int custom_vehicle_cycle_index;  // rotating index over custom vehicle records
extern int custom_vehicle_cycle_next_at;  // clock value of the next cycle step
extern int custom_vehicle_cycle_retries;  // countdown used during the cycle
extern int64 custom_vehicle_list;  // pointer to custom vehicle handle records
extern int vehicles_int_2ffdd8;
extern int128 custom_vehicle_last_entity;  // entity handle last handled
extern int vehicles_int_2ffdf0;
extern int vehicles_int_2ffdf4;
extern int vehicles_int_2ffdf8;
extern int int_2ffdfc;
extern int vehicles_int_2ffe00;
extern int paint_target_model;  // value compared to detect a vehicle change
extern int128 player_handling_vehicle;  // saved vehicle handle and handling values
extern int player_handling_apply_state;  // stage of applying handling after entering car
extern int is_player_handling_changed;  // set while handling values are replaced
extern uint8 vehicles_data_2ffe94;
extern int vehicles_int_2ffeb4;
extern uint8 vehicles_data_2ffeb8;
extern int vehicles_int_2ffee0;

// ---- Weapons ----
extern char * weapons_pointer_225220[9];
extern uint8 * weapons_pointer_225270;
extern uint32 weapons_data_240ee0[4];
extern int128 peds_block_2413e0;
extern int128 weapons_block_2419b0;
extern int128 block_241b20;
extern uint8 weapons_data_242da0;
extern uint8 weapons_data_243398;
extern float weapons_data_243948[2];
extern float weapons_data_243960[2];
extern uint8 weapons_data_243bb0;
extern uint8 weapons_data_2442e0;
extern char aPlaceACopy[13];
extern char * aWeapCarryInvXX;
extern char * aHurtProtectedR;
extern char * aDuplicateTheCo;
extern char * aDuplicateTheCo_0;
extern char * aDualLeftGunXGo;
extern char * aTurnOffBulletT;
extern char * aTyroneSDot;
extern char * aDefault;
extern char * aThisWeaponIsNo;
extern char * aRocketNotLoade;
extern char * aWeaponNotLoade;
extern char * aObject;
extern char * aWeapRemoveAllD;
extern char aLoadoutSavedDW[26];
extern char * aWeapCarryInvXL;
extern char * aTetherTiedRedL;
extern char * aTetherAnchorSe;
extern char * aHoldAPlainGun;
extern char * aTheGameRefused_2;
extern char * aSSNModelXNHeal;
extern char * aMapNDM;
extern char * aNothingIn300M;
extern char * aSpawnQueueFull_1;
extern char aSpeedDKmHNDMph[23];
extern char * aDuplicateACarI;
extern char * aDuplicateTheLa;
extern char * aAttackForceSLa;
extern char * aSignature;
extern char * aTetherNothingT;
extern char * aTheModelDidNot;
extern char aAiDriverNoRedL[35];
extern char * aOwnedToStorage;
extern char * aTetherThisTarg;
extern char * aDuplicateThisP;
extern char aNoCarOfYoursTo[23];
extern char * aTornadoHoldsD;
extern char * aWeapRemoveStop;
extern char * aWedWhoDSpecXKi;
extern char * aWeaponThrowHit;
extern char * aArmXSpecXD;
extern char * aTint;
extern char * aOil;
extern char * aVarnish;
extern char * aWeapondecoMate;
extern char * aWeapondecoMate_0;
extern char * aSlotidWeaponmo;
extern char * aLeonidaHurt;
extern char * aWeapPutBackDOf;
extern char * aHurtProtectedP;
extern char * aWedSXRefusedCh;
extern char * aWedSXDInTheSlo;
extern char * aAimbotPedXDown;
extern char * aAimbotKnockJet;
extern char * aWeapRemoveXS;
extern char * aWeaponThrowXBa;
extern char * aMission_0;
extern char * aPaintGunPerson;
extern char * aWedSXFailedSen;
extern char * weapons_text_264494;
extern char * aPutBackInStora;
extern char * aWeaponsRemoved;
extern uint8 data_26f930[4];
extern uint8 weapons_data_26f93c;
extern uint32 weapons_data_271260[112];
extern uint8 weapons_data_272fba[22];
extern uint8 weapons_data_279af0;
extern uint32 weapons_data_27b5b0[8];
extern uint64 weapons_data_27b5d0[10];
extern uint8 weapons_data_27b620;
extern uint8 weapons_data_27b630;
extern uint8 weapons_data_27b6f0;
extern uint8 weapons_data_27b7e8[5];
extern uint8 weapons_data_27b800;
extern uint8 data_27b9a0;
extern uint8 weapons_data_27b9c0;
extern uint8 weapons_data_27b9e0[112];
extern uint8 weapons_data_27ba50;
extern int weapons_data_27bb04[12];
extern uint8 weapons_data_27bb34[132];
extern uint8 weapons_data_27bbb8;
extern uint8 weapons_data_27bc40[48];
extern uint8 weapons_data_27bc70;
extern uint32 weapons_data_27bd00[240];
extern uint8 weapons_data_27c0c0;
extern uint8 weapons_data_27c0cc[12];
extern uint8 weapons_data_27c0d8;
extern uint32 weapons_data_27c0f0[12];
extern uint32 weapons_data_27c120[8];
extern uint32 weapons_data_27d990[24];
extern uint32 weapons_data_27d9f0[6];
extern uint8 weapons_data_28093e;
extern uint8 weapons_data_2c9000;
extern int64 long_2c9180;
extern int cloth_pose_apply_count;  // counter of pose passes over cloth and skeleton
extern int int_2c9190;
extern int int_2c9194;
extern int weapons_int_2caed0;
extern int weapons_int_2caed4;
extern int weapons_int_2caed8;
extern int weapons_int_2caedc;
extern int weapons_int_2cb264;
extern int weapon_force_multiplier;  // setting multiplied by 10 to push along a direction
extern int weapons_int_2cb26c;
extern int weapons_int_2cb270;
extern int weapons_int_2cb274;
extern int int_2cb288;
extern int int_2cb28c;
extern int16 short_2cb290;
extern Vec256 block_2cb292;
extern int128 left_hand_gun_handle;  // handle of the gun object in the left hand
extern int int_2cb2e8;
extern int int_2cb2ec;
extern int int_2cb334;
extern int int_2cb338;
extern int64 long_2cb33c;
extern int int_2ceabc;
extern uint32 data_2cec50;
extern int weapon_protection_request;  // state asking for ped protection
extern uint8 data_2e0140;
extern uint8 protected_ped_list;  // peds protected from damage
extern int weapons_int_2e0860;
extern int int_2e0bd0[];
extern uint8 weapons_data_2e0bd4;
extern char weapons_byte_2e0bd6;
extern int weapons_int_2e0bd8;
extern int weapons_int_2e0bdc;
extern int weapons_int_2e0be0;
extern int weapons_int_2e0be4;
extern int64 weapons_long_2e0be8;
extern int64 weapons_long_2e0bf0;
extern uint8 weapons_data_2e0bf8;
extern int weapons_int_2e0ca0;
extern int weapons_int_2e0ca4;
extern int player_protection_mode;  // protection setting applied to the ped
extern int chosen_bullet_type;  // ammo effect choice of 1 to 5
extern int weapons_int_2eb288;
extern int weapons_int_2eb28c;
extern int weapons_int_2eb290;
extern int weapons_int_2eb294;
extern int weapons_int_2eb298;
extern int weapons_int_2eb29c;
extern int weapons_int_2eb2a0;
extern int weapons_int_2eb2a4;
extern int weapons_int_2eb2a8;
extern int weapons_int_2eb2ac;
extern int weapon_damage_choice;  // weapon setting of 1 to 11
extern int int_2eb2b4;
extern int weapons_int_2eb2b8;
extern int weapons_int_2eb2bc;
extern int weapon_tint_choice;  // weapon setting of 1 to 49
extern int weapon_color_choice;  // weapon color choice, above 7 is rainbow
extern int weapons_int_2eb2c8;
extern int saved_item_original_count;  // number of entries in original value table
extern int64 long_2ee140;
extern int aimbot_target_key;  // handle of the target the aimbot is finishing
extern int int_2ee14c;
extern int aimbot_finish_wait_count;  // countdown used while finishing off a target
extern int aimbot_finish_count;  // counter of finishing attempts
extern uint8 saved_item_original_values;  // pairs of item key and original value
extern int aimbot_target_limit;  // bone or count choice, valid from 1 to 8
extern int weapons_int_2ee214;
extern int weapons_int_2ee218;
extern int64 int_2ee6c8;
extern int weapons_int_2ee750;
extern uint8 data_2f1718;
extern int int_2f17a0;
extern int int_2f17a4;
extern int int_2f17a8;
extern int int_2f17ac;
extern int weapons_int_2f17b8;
extern int64 weapons_long_2f17c0;
extern int64 weapons_long_2f17c8;
extern int64 weapon_effect_switch_pair;  // two values gating weapon effects and inventory
extern int weapons_int_2f17d8;
extern int128 weapon_target_entity;  // entity handle saved by weapon options
extern int64 held_weapon_action_handle;  // nonzero enables a pad button weapon action
extern int weapons_int_2f17f8;
extern int weapon_action_started_at;  // clock value saved by a weapon action
extern int weapons_int_2f1800;
extern int weapons_int_2f1808;
extern int weapons_int_2f1818;
extern int weapons_int_2f181c;
extern int weapons_int_2f1820;
extern int is_blast_protection_requested;  // set when an explosion protects the player
extern int weapons_int_2f182c;
extern int weapons_int_2f1830;
extern int weapons_int_2f1834;
extern int weapons_int_2f1838;
extern int weapons_int_2f183c;
extern int128 protected_blast_position;  // position of the last player-protected explosion
extern int weapons_int_2f1850;
extern int weapons_int_2f1858[];
extern int weapons_int_2f185c;
extern int weapon_wait_frame_count;  // timeout counter up to 300
extern int weapons_int_2f1864;
extern int explosive_retry_count;  // countdown of three tries for explosion spawn
extern int64 explosive_model_hash;  // model hash used for the spawned explosion
extern int128 explosive_entity;  // entity handle of the spawned explosion object
extern int weapons_int_2f1908;
extern int64 explosive_model_request;  // streaming handle for the explosive model
extern int weapons_int_2f1918;
extern int weapons_int_2f1920;
extern int weapons_int_2f1924;
extern int weapons_moved_count;  // count of items moved to a slot
extern int weapon_give_step_at;  // clock value pacing weapon steps
extern int weapons_int_2f1930;
extern int weapons_int_2f1938;
extern int weapons_int_2f193c;
extern int removed_weapon_count;  // number of weapons removed by remove all
extern int weapons_returned_to_storage;  // owned weapons moved back during remove all
extern int weapon_remove_step_count;  // steps used by remove all weapons
extern int weapon_remove_next_at;  // clock value of the next removal step
extern int weapons_int_2f1950;
extern int64 weapons_long_2f1958;
extern int64 weapon_inventory_list;  // pointer to weapon list with a count field
extern uint8 weapon_message_text;  // text buffer for a translated weapon message
extern uint8 weapons_data_2f19c4;
extern uint8 weapon_name_text;  // text buffer copied for weapon display
extern uint8 weapons_data_2f1a02;
extern int int_2f1a10;
extern int weapons_int_2f1a14;
extern int weapons_int_2f1a18;
extern int weapons_int_2f1a1c;
extern int weapons_int_2f1a20;
extern int128 weapons_block_2f1a30;
extern int weapon_ammo_native_result;  // value returned by a native, compared to limit
extern int weapons_int_2f1a44;
extern int weapons_int_2f1a48;
extern int weapons_int_2f1a4c;
extern int64 weapon_direction_vector;  // direction vector scaled by speed
extern int128 weapons_block_2f1a60;
extern int weapons_int_2f1a70;
extern int weapons_int_2f1a74;
extern int weapons_int_2f1a78;
extern int weapons_int_2f1a7c;
extern int64 weapon_aim_offset_pair;  // values used to scale the spawn offset
extern uint8 weapons_data_2f1a90;
extern int weapons_int_2f1aa0;
extern int weapon_effect_choice;  // chosen value, zero meaning none
extern int weapons_int_2f1aa8;
extern int launched_entity_count;  // number of hit entities launched
extern int128 weapons_long_2f1af8;
extern int weapons_int_2f1b1c;
extern int64 thrown_weapon_shared_block;  // pointer to thrown weapon flight data
extern int64 weapons_long_2f1cb0;
extern int weapons_int_2f1cb8;
extern int weapon_mod_queue[];  // queue header and entries of weapon mod changes
extern int64 weapon_mod_queue_counts;  // entry count and applied index of mod queue
extern int weapons_int_2f2418;
extern int int_2f241c;
extern int weapon_mod_applied_at;  // clock value of the last applied mod
extern int64 weapon_editor_data;  // pointer to weapon mod slot data
extern int int_2f24e0;
extern int weapon_editor_target_kind;  // whose weapon is edited, 2 treated specially
extern int64 weapon_component_data;  // pointer to weapon component records
extern int64 weapon_mod_table;  // address of the mod table being used
extern int int_2f2530;
extern int int_2f253c;
extern uint8 data_2f2540;
extern int weapons_int_2f254c;
extern int int_2f2550;
extern uint128 weapons_data_2f2554;
extern int weapons_int_2f2564;
extern Vec256 weapons_block_2f2580;
extern Vec256 weapons_block_2f25a0;
extern Vec256 applying_mod_record;  // copy of the mod option being applied
extern Vec256 weapons_block_2f25e0;
extern Vec256 found_mod_record;  // mod option returned for a slot
extern Vec256 weapons_block_2f2620;
extern int128 weapons_block_2f2640;
extern int128 weapons_block_2f2650;
extern uint8 weapon_mod_slot_option_counts;  // per slot values compared with option index
extern uint32 weapon_mod_slot_selections[40];  // per slot selected mod values
extern int is_weapon_effect_object_on;  // weapon effect with spawned object is active
extern uint128 weapon_effect_entity;  // entity handle spawned for the weapon effect
extern int128 weapon_effect_target;  // second entity handle of the weapon effect
extern int64 weapon_effect_model_request;  // streaming handle for the effect model
extern int gun_effect_stage;  // stage of the held entity gun effect
extern Vec256 gun_held_entities;  // two entity handles held by the gun effect
extern int gun_effect_kind;  // kind of gun effect running
extern int64 gun_effect_state_words;  // state words cleared on release
extern uint8 weapons_data_2f5160;
extern uint8 weapons_data_2f519f;
extern uint8 weapons_data_2f51a0;
extern uint8 weapons_data_2f51df;
extern int128 weapon_aimed_entity;  // entity handle tracked by weapon effects
extern uint8 weapon_target_info_text;  // formatted name, model, health and distance
extern uint8 weapon_target_name_text;  // name part of the target info text
extern int64 beam_weapon_data;  // beam target record with points and colour
extern uint8 beam_weapon_line_style;  // colour or style data for beam lines
extern uint8 weapons_data_2f52a0;
extern int beam_weapon_length;  // distance of the beam to its target
extern int weapons_int_2f52b0;
extern int beam_weapon_color_value;  // value used when drawing the beam

// ---- Weather ----
extern uint8 weather_data_222780;
extern int128 weather_block_2411b0;
extern int128 block_242270;
extern uint16 weather_data_242c78[4];
extern float weather_data_2435e8[2];
extern float weather_data_243c98[2];
extern float weather_data_243ca0[2];
extern Vec256 block_244f20;
extern char * aTheyAreSafeNow;
extern char * aNoneTakeOneBel_0;
extern char * aHiddenWaitsFor;
extern char * aTornadoDEffect;
extern char * aTheyDidNotMake;
extern char * a2StormsOrMoreL;
extern char * aStormSTypeDAtD;
extern char aRelationshipPo[20];
extern char * aFx5RmHDExistsD;
extern char * aShelter;
extern char * aSomebodyElsePi;
extern char * aBringThemToThe;
extern char * aAMissionHasBeg;
extern char * aTaken;
extern char * aLastStorm;
extern char * aItIsHereDriveI;
extern char * aNoFreeSeatForT;
extern char * aTimecycleModif_0;
extern char * aTimecycleModif;
extern char * aLightning;
extern char * aAlreadyGone;
extern char * aChaseVehicle;
extern char * aCloudSizeUnava;
extern char aUnownedRemoved[17];
extern char * aTheWeatherStat;
extern char * aMAwayCaughtOnC;
extern char * aMoneyShot;
extern char * aTheyAreIn;
extern char * aTheStormMovesO;
extern char * aTooLate;
extern char * aNobodyWaitsAny;
extern char * aRescued;
extern uint32 weather_data_279194[3];
extern uint8 weather_data_2791a0[20];
extern uint64 weather_data_27a0c0[6];
extern uint32 weather_data_27e770[8];
extern uint8 weather_data_27e790;
extern uint8 weather_data_27e7c4;
extern uint16 weather_data_27e7d0[16];
extern uint8 weather_data_27e7f0;
extern uint8 weather_data_27e898[8];
extern int weather_blend_percent;  // 0 to 100 progress of a world option change
extern uint16 * aNoneTakeOneBel;
extern int storm_chase_intensity;  // tornado strength factor between 0 and 1
extern int weather_data_2cb820[8];
extern int weather_option_pending;  // state of a queued world option change
extern int area_option_first_state;  // pending state of one area entity option
extern int area_option_second_state;  // pending state of another area entity option
extern int int_2ebfa4;
extern int int_2ec080;
extern int is_storm_job_finished;  // state that stops the storm job from starting
extern int storm_job_request;  // pending request of the storm job
extern int64 storm_velocity_xy;  // x and y movement of the storm
extern int64 weather_long_2ec0c0;
extern float weather_data_2ec0c8;
extern int weather_int_2ec0cc;
extern int64 weather_long_2ec0d0;
extern int64 storm_stage_pair;  // two stage values of the storm job
extern int storm_strength_factor;  // float strength of the storm, starts at 1
extern int weather_int_2ec108;
extern int weather_int_2ec148;
extern int job_previous_weather;  // weather to restore after the job
extern int job_weather_hash;  // weather used by the job
extern int has_job_changed_weather;  // set when the job changed the weather
extern int job_weather_blend;  // blend value used to restore the weather
extern int weather_int_2ec160;
extern int weather_int_2ec164;
extern int weather_int_2ec168;
extern int weather_int_2ec16c;
extern int job_weather_state;  // weather state reset when restoring
extern int weather_type_set_by_menu;  // last weather value written by menu, to spot outside changes
extern int weather_changed_elsewhere_bits;  // sticky bits set when the game or other code changed the weather
extern char * storm_chase_status_text;  // text buffer appended during storm chase
extern int storm_job_mode;  // current mode of the storm job, checked by weapon options
extern int storm_chase_frame_counter;  // counter incremented in storm chase update
extern int64 storm_road_spawn_point;  // road point found near the storm target
extern int weather_int_2ec91c;
extern int weather_int_2ec920;
extern int storm_phase_started_at;  // clock value used for elapsed time in storm chase
extern int weather_int_2ec9b8;
extern int weather_int_2ec9d4;
extern int weather_int_2ec9f0;
extern int weather_int_2eca48;
extern char weather_byte_2eca4c;
extern int weather_int_2eca54;
extern int weather_int_2eca58;
extern uint8 * weather_data_2ecac0;
extern uint8 weather_data_2ecaf0[48];
extern uint8 weather_data_2ecb20;
extern char storm_value_text;  // text buffer for formatted storm job number
extern uint8 * weather_data_2ecc00;
extern uint8 weather_data_2ecc18;
extern uint8 * weather_data_2ecc20;
extern uint8 * weather_data_2ecc30;
extern uint8 * weather_data_2ecc44;
extern int weather_int_2ecc60;
extern int is_weapon_test_blocked;  // nonzero blocks weapon behavior during storm job
extern int64 int_2ecc70;
extern int int_2ecc78;
extern int int_2ecc7c;
extern int64 tornado_center_position;  // position the tornado pieces are placed around
extern int weather_int_2ecc88;
extern int64 tornado_direction_vector;  // direction pair used to place tornado pieces
extern int weather_int_2ecc94;
extern int int_2ef05c;
extern int weather_override_mode;  // mode 1 or 2 driving timecycle override
extern int world_engine_state_mode;  // saved world engine setting bound to a row
extern int int_2efc34;
extern int main_loop_int_2efc38;
extern int64 tornado_position;  // center position vector of the tornado
extern int tornado_height;  // height value of the tornado center
extern int64 tornado_shared_data;  // pointer to tornado state block
extern int64 tornado_debris_table;  // pointer to table of debris object entries
extern int64 weapon_shared_block;  // pointer to block shared with tornado pull
extern int area_entity_option_a;  // world option packed as bit 4 of area options
extern int world_option_master_switch;  // world option checked before other world options
extern int world_chaos_option_a;  // world option checked by chaos ped update
extern int world_chaos_option_b;  // world option checked by chaos, reset by engine
extern int world_chaos_option_c;  // third world option checked by chaos ped update
extern int world_engine_saved_option;  // world option saved by name and applied by engine
extern int weather_int_2f62b0;
extern int weather_int_2f62b4;
extern int timecycle_applied_strength;  // value stored by timecycle override
extern int timecycle_applied_modifier;  // second value stored by timecycle override
extern int weather_int_2f62c0;
extern int timecycle_last_modifier_id;  // value compared to detect a timecycle change
extern int64 weather_long_2f62c8;
extern int64 weather_long_2f62d0;
extern int64 weather_long_2f62d8;
extern int64 timecycle_modifier_data;  // pointer to game data changed by override
extern int64 long_2f62e8;
extern uint64 timecycle_saved_entries[6];  // table of values saved by the override
extern int64 weather_long_2f6320;
extern char is_cloud_change_active;  // byte flag of the cloud update
extern char weather_byte_2f6329;
extern int weather_int_2f632c;
extern int is_weather_pad_bit_one;  // pad state bit 1 read by weather update
extern int weather_int_2f6334;
extern int weather_int_2f6338;
extern int weather_int_2f633c;
extern uint8 weather_data_2f6340;
extern int is_weather_pad_bit_two;  // pad state bit 2 read by weather update
extern int weather_int_2f63ac;
extern int64 cloud_settings_data;  // pointer to data checked by cloud update
extern int weather_int_2f63b8;
extern int cloud_saved_value;  // value saved when the setting is at 100
extern int weather_int_2f63c0;
extern int64 long_2f63c8;

// ---- World Map ----
extern uint8 world_map_data_2225b0;
extern char * aMreplayXRowDKi;
extern char * aNumchildren;
extern char * aSpBlipSweepDLe;
extern char * aIplXHeldByTheS;
extern char * aMinimapHudPath;
extern char * aIplLoadXKindDS;
extern char * aIplRawXFamDDep;
extern uint8 data_277ea0;
extern uint64 data_277fa0[48];
extern uint8 data_278120[160];
extern uint8 data_2781c0;
extern uint8 world_map_data_27e420;
extern int int_2c9a7c;
extern int switched_map_part_id;  // map part currently switched on, -1 for none
extern int saved_streaming_setting;  // streaming setting to restore, negative when unset
extern int int_2ca1c4;
extern int map_switch_state;  // data block of the running map switch, nonzero while busy
extern int saved_streaming_value;  // value saved before a map switch, put back later
extern int pending_map_area_value;  // map area value waiting to be applied
extern int int_2ca214;
extern int int_2ca218;
extern int requested_map_file_count;  // number of map files currently requested
extern int64 long_2ca220;
extern int int_2ca228;
extern Vec256 block_2ca230;
extern Vec256 block_2ca250;
extern Vec256 block_2ca2b0;
extern Vec256 block_2ca2d0;
extern Vec256 block_2ca2f0;
extern Vec256 world_map_data_2ca310;
extern uint128 * data_2ca530;
extern int is_map_teleport_pending;  // set while a teleport waits for the map switch
extern int64 long_2ca774;
extern int int_2ca77c;
extern int int_2ca780;
extern int int_2ca784;
extern int int_2ca788;
extern int int_2ca78c;
extern int queued_map_request_count;  // number of map requests noted for release
extern int int_2ca794;
extern int int_2ca940;
extern int int_2ca944;
extern int loaded_interior_id;  // interior that was loaded and whose sets are applied
extern int interior_entity_set_mask;  // bits of interior entity sets already applied
extern int world_change_step_count;  // number of steps in the world change replay
extern int world_change_active_id;  // which world change the replay belongs to
extern int64 long_2cab18;
extern int int_2cab28;
extern int int_2cab2c;
extern int64 world_change_target_key_low;  // first half of the key of the world change target
extern int64 world_change_target_key_high;  // second half of the key of the world change target
extern char world_change_step_total;  // count of recorded change steps, at most 12
extern char * world_change_definition;  // pointer to the world change being replayed
extern int64 route_arrow_buffer;  // buffer of queued route arrows
extern int is_map_switch_streaming;  // streaming setting set during map switches
extern int64 long_2ed508;
extern int world_map_int_2f5488;
extern int64 minimap_overridden_object;  // pointer saved while minimap scale is changed
extern int world_map_int_319c50;
extern int world_map_int_319c54;
extern int minimap_original_value;  // value saved and written back to minimap
extern int64 world_map_long_319c5c;
extern int world_map_int_319c64;
extern int world_map_int_319c68;
extern int world_map_int_319c6c;
extern int minimap_override_scale;  // 0.47 divided scale compared to current value
extern int world_map_int_319c74;

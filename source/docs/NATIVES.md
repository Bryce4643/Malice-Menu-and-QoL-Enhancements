# The natives Leonida uses

Natives are the script functions of GTA VI. The menu calls **609** of them. In the source each has its name with `NATIVE_` in front; `src/menu/game.h` holds the addresses for both versions of the game.

Names, parameters and how sure they are come from `nativeinfo.json`, compared with the NativeDB of ScriptHook VI (CC BY 4.0, https://github.com/modpapi/scripthook-vi, read through https://github.com/VI-MP/natives). Where both lists differ, the other name stands behind it (40 times).

| Group | Natives |
|---|---|
| [AUDIO](#audio) | 15 |
| [CAMERA](#camera) | 21 |
| [CLOCK](#clock) | 3 |
| [COLLECTABLE](#collectable) | 2 |
| [DATABINDING](#databinding) | 2 |
| [DECORATOR](#decorator) | 4 |
| [ENTITY](#entity) | 64 |
| [EVENT](#event) | 5 |
| [FIRE](#fire) | 5 |
| [GRAPHICS](#graphics) | 28 |
| [HUD](#hud) | 5 |
| [INTERIOR](#interior) | 7 |
| [INVENTORY](#inventory) | 9 |
| [ITEMDATABASE](#itemdatabase) | 3 |
| [LAW](#law) | 6 |
| [MAP](#map) | 11 |
| [MISC](#misc) | 32 |
| [MOBILE](#mobile) | 1 |
| [OBJECT](#object) | 12 |
| [PAD](#pad) | 5 |
| [PATH](#path) | 9 |
| [PED](#ped) | 103 |
| [PERSCHAR](#perschar) | 7 |
| [PHYSICS](#physics) | 3 |
| [PLAYER](#player) | 35 |
| [SHAPETEST](#shapetest) | 3 |
| [STATS](#stats) | 4 |
| [STREAMING](#streaming) | 29 |
| [TASK](#task) | 43 |
| [TXD](#txd) | 1 |
| [UIEVENTS](#uievents) | 1 |
| [UNLOCK](#unlock) | 2 |
| [VEHICLE](#vehicle) | 97 |
| [WATER](#water) | 2 |
| [WEAPON](#weapon) | 30 |

## AUDIO

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_RADIO_STATION_TRACK_LIST` | `0xB48309D0B2155BB0` | void | bits32 station, bits32 trackList, bits32 arg2, bits32 arg3 | `0x6ED04D0` | `0x6DF2310` | exe-ghidra-consensus-3 | radio |
| `DISABLE_PED_PAIN_AUDIO` | `0x6BF04F17565BE3E1` | void | Entity entityCandidate, bits32 arg1 | `0x6ED03A0` | `0x6DF21E0` | hash-proven | player |
| `FLUSH_RADIO_STATION_TRACK_LIST` | `0x6EDC1C472F721353` | void | bits32 arg0 | `0x6ECF3E0` | `0x6DF1220` | iter1-medium | radio |
| `FREEZE_RADIO_STATION` | `0xEC7A2C2F79854901` | void | bits32 arg0 | `0x6ED1330` | `0x6DF3170` | model-verified-medium | radio |
| `GET_CURRENT_TRACK_DURATION` | `0xBD161DCEA2827A85` | float32 | bits32 radioStation | `0x6ED99E0` | `0x6DFB820` | exe-ghidra-medium | online_session, radio |
| `GET_CURRENT_TRACK_TIME` | `0x9F04FC8DDB7DC4CA` | float32 | bits32 arg0 | `0x6ED9B20` | `0x6DFB960` | exe-behaviour-medium | online_session, radio, sky |
| `GET_CURRENT_TRACK_TIME_REMAINING` | `0xC5B48E0FBDE625BF` | float32 | bits32 arg0 | `0x6EE1250` | `0x6E03070` | exe-behaviour-medium | radio |
| `GET_PLAYER_RADIO_STATION_HAS_STARTED` | `0x53342055DCF38688` | byte | bits32 ignorePlaying | `0x6EDA140` | `0x6DFBF80` | exe-ghidra-consensus | online_session, radio |
| `GET_PLAYER_RADIO_STATION_INDEX` | `0x3F95236C1750883B` | bits64 | - | `0x6ED4460` | `0x6DF62B0` | corroborated | online_session, radio |
| `PLAY_PAIN` | `0xFC75A31343651E99` | void | bits64 arg0, bits64 arg1, uint32 arg2, float32 arg3, bool32 arg4 | `0x6EDEEB0` | `0x6E00CD0` | hash-proven | faces, peds |
| `SET_SIREN_WITH_NO_DRIVER` | `0x4691430DE010F97C` | void | Entity entityCandidate, bits32 arg1 | `0x6ECEBA0` | `0x6DF09E0` | corroborated | online_vehicles |
| `SKIP_RADIO_FORWARD` | `0x71D163DA92244226` | void | - | `0x6ECCB10` | `0x6DEEA40` | corroborated | menu_options |
| `SKIP_RADIO_STATION_FORWARD` | `0x26B0B99597630CA0` | bits64 | bits32 arg0, float32 arg1 | `0x6ED29C0` | `0x6DF4800` | exe-behaviour-medium | online_session, radio |
| `STOP_PED_SPEAKING` | `0xAADF1C2C629B28BF` | void | Entity entityCandidate, bits32 arg1 | `0x6ED48B0` | `0x6DF6700` | hash-proven | online_players |
| `UNFREEZE_RADIO_STATION` | `0xC84DC8F4AF232CC2` | void | bits32 arg0 | `0x6ED4F90` | `0x6DF6DE0` | exe-behaviour+list | radio |

## CAMERA

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ATTACH_CAM_TO_ENTITY` | `0x904F5A6D023F2080` | void | int32 arg0, block128 arg1, block128 arg2, bits32 arg3 | `0x6F1A190` | `0x6E3ACD0` | corroborated | first_person |
| `CAM_SET_GAMEPLAY_WORLD_HEADING` | `0x224E1DBA852E7778` | void | float32 arg0, float32 arg1, bool32 arg2 | `0x6F1EB20` | `0x6E3E990` | exe-behaviour-medium | portals, vehicles |
| `CREATE_CAMERA` | `0x15B993B9A8320786` | int32 | bits32 arg0, bool32 arg1 | `0x6F1BC70` | `0x6E3BDF0` | corroborated | first_person |
| `CUT_GAMEPLAY_CAM_TO_RELATIVE_HEADING_AND_PITCH` | `0x19A22EB794602C16` | void | float32 arg0, float32 arg1 | `0x6F1EC60` | `0x6E3EAD0` | iter2-medium | sky, weapons |
| `DESTROY_CAM` | `0x2802AEBAB1981F49` | void | bits32 arg0, bool32 arg1 | `0x6F18540` | `0x6E39C70` | corroborated | teleport |
| `DOES_CAM_EXIST` | `0x89B028FBEAC52BA8` | bool | int32 arg0 | `0x6F18AC0` | `0x6E3A060` | corroborated | camera, first_person, teleport |
| `GET_FINAL_RENDERED_CAM_COORD` | `0x13D4BE90ACAD1FDA` | Vector3 | - | `0x6F1B410` | `0x6E3B860` | corroborated | camera, first_person |
| `GET_GAMEPLAY_CAM_ROT` | `0xA7D6A859FDAD2D4A` | Vector3 | bits32 mode | `0x6F1A4D0` | `0x6E3AD90` | corroborated | first_person, vehicles |
| `IS_CAM_RENDERING` | `0x3AC92C60BBEA0759` | bool | int32 arg0 | `0x6F19270` | `0x6E3A480` | corroborated | camera, teleport |
| `IS_GAMEPLAY_CAM_SHAKING` | `0x5F5B241015B3A0B5` | bool | - | `0x6F1C0A0` | `0x6E3C2B0` | corroborated | menu_effects, peds |
| `IS_SCREEN_FADED_OUT` | `0x20D007B80AB8D37F` | bool | - | `0x6F19D60` | `0x6E3A9E0` | verified-descriptive | online_vehicles |
| `POINT_CAM_AT_ENTITY` | `0xF8B2C59E03D79819` | void | int32 arg0, block128 arg1, block128 arg2, bits32 arg3 | `0x6F19E00` | `0x6E3AA80` | corroborated | first_person |
| `RENDER_SCRIPT_CAMS` | `0x1B6BD1B0CCD7EE98` | void | bool32 arg0, bits32 arg1, int32 arg2, bits32 arg3, bits32 arg4, bits32 arg5 | `0x6F1A040` | `0x6E3AAE0` | corroborated | first_person, teleport |
| `SET_CAM_ACTIVE` | `0x9EC7FF3778D6A435` | void | int32 arg0, bits32 arg1 | `0x6F18C30` | `0x6E3A120` | corroborated | first_person |
| `SET_CAM_COORD` | `0x611B6219061182BE` | void | int32 arg0, block128 arg1, bits32 arg2 | `0x6F18860` | `0x6E39F00` | corroborated | camera, first_person |
| `SET_CAM_FOV` | `0x77262BD6D89991A6` | void | int32 arg0, float32 arg1 | `0x6F18400` | `0x6E39C20` | corroborated | first_person |
| `SET_CAM_NEAR_CLIP` | `0x8D59EC9B56DBFD7D` | void | int32 arg0, float32 arg1 | `0x6F19360` | `0x6E3A530` | corroborated | first_person |
| `SET_CAM_ROT` | `0xF52878E69C20597E` | void | int32 arg0, block128 arg1, bits32 arg2, bits32 arg3 | `0x6F19430` | `0x6E3A580` | corroborated | first_person |
| `SET_VIEW_MODE_FIRST_PERSON` | `0xF800DCFF50A3EC2B` | void | bool32 arg0 | `0x6F189B0` | `0x6E39F60` | iter2-medium | natives |
| `SHAKE_GAMEPLAY_CAM` | `0xAFADFAD6264CE4B9` | void | bits32 arg0, float32 arg1 | `0x6F1A130` | `0x6E3AC70` | corroborated | menu_effects, peds, weather |
| `STOP_GAMEPLAY_CAM_SHAKING` | `0x6F049A061F21BC2D` | void | bool32 arg0 | `0x6F1CD30` | `0x6E3CC50` | corroborated | menu_effects, peds |

## CLOCK

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_TO_CLOCK_TIME` | `0x88FE2CC95483DAE3` | void | int32 hours, int32 minutes, int32 seconds | `0x6F148F0` | `0x6E363B0` | corroborated | time_effects |
| `GET_CLOCK_HOURS` | `0x3D4E6E6637D30DF7` | int32 | - | `0x6F14800` | `0x6E362C0` | verified-high | first_person, online_session |
| `SET_CLOCK_TIME` | `0x04D21127C5AD3A60` | void | int32 hour, int32 minute, int32 second, bool32 flag | `0x6F144D0` | `0x6E35F90` | verified-high | online_session, time_effects |

## COLLECTABLE

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `COLLECTABLE_CATEGORY_GET_COUNT` (or `_COLLECTABLE_CATEGORY_GET_NUM_COLLECTABLES`) | `0x9D152BCB9D354824` | bits64 | bits32 arg0, bits32 arg1 | `0x6F267E0` | `0x6E46980` | exe-behaviour-medium | player |
| `COLLECTABLE_CATEGORY_GET_NUM_FOUND` | `0x2FF01EA5AB9E37DE` | bits64 | bits32 arg0, bits32 arg1 | `0x6F27650` | `0x6E477F0` | listing-guess | player |

## DATABINDING

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `DATABINDING_UNREGISTER_OBJECT_BY_ID` | `0xEB1A870A7237E037` | void | bits32 arg0 | `0x71618B0` | `0x707CD50` | iter2-medium | flash_ui |
| `REGISTER_OBJECT` | `0xA6F162820AC173A1` | void | bits32 arg0, bits64 arg1 | `0x7160B50` | `0x707BFF0` | iter1-high | flash_ui |

## DECORATOR

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `DECOR_EXIST_ON` | `0xCB9B2320262E3240` | bool | block128 arg0, bits32 arg1 | `0x6F22F80` | `0x6E43110` | corroborated | game_objects, vehicles |
| `DECOR_GET_BOOL` | `0x8E544E68210C0E4F` | bits64 | block128 arg0, bits32 arg1 | `0x6F22CF0` | `0x6E42E80` | corroborated | vehicles |
| `DECOR_GET_INT` | `0x889D0264BB249D8D` | bits64 | block128 entity, bits32 key | `0x6F22B90` | `0x6E42D20` | verified-high | game_objects |
| `DECOR_GET_STRING` | `0x3B4DC664B99D2889` | bits64 | block128 arg0, bits32 arg1 | `0x6F238C0` | `0x6E43A50` | exe-behaviour | vehicle_paint |

## ENTITY

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `APPLY_FORCE_TO_ENTITY` | `0xCCC0F63B0EA170A2` | void | unknown arg0, unknown type, unknown force, unknown offset, unknown bone, unknown dirRel, unknown arg6, unknown massScale, unknown unused, unknown clamp | `0x6F61E40` | `0x6E837A0` | corroborated | movement, peds, weapons |
| `ATTACH_ENTITY_TO_ENTITY` | `0x54F86920946442C7` | void | Entity entityCandidate, block128 arg1, int32 arg2, block128 arg3, block128 arg4, bits32 arg5, bits32 arg6, bits32 arg7, bits32 arg8, bits32 arg9 | `0x6F63BB0` | `0x6E85580` | corroborated | menu_options, natives, online_combat, online_players, rewind, spooner |
| `ATTACH_ENTITY_TO_ENTITY_PHYSICALLY` | `0x5E9BCB7E49D65BC3` | void | Entity entityCandidate, pointer arg1 | `0x6F66A60` | `0x6E88660` | corroborated | spooner |
| `BREAK_ENTITY_FRAGMENT_AT_BONE` | `0x6794003CE830F2E7` | void | Entity entityCandidate, int32 arg1, bits32 arg2 | `0x6F62B60` | `0x6E84530` | exe-behaviour-medium | online_session, rewind |
| `CLEAR_ENTITY_LAST_DAMAGE_ENTITY` | `0xB23102F044E65382` | void | block128 arg0 | `0x6F6DC80` | `0x6E8F540` | corroborated | online_combat, online_session, rewind, weapons |
| `DETACH_ENTITY` | `0x4071352C9B321629` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x6F5B310` | `0x6E7CAE0` | corroborated | menu_options, online_combat, peds, spooner, vehicles, weapons |
| `DOES_ENTITY_HAVE_PHYSICS` | `0x4D5F4AE35AED4C0E` | bool | Entity entityCandidate | `0x6F64EF0` | `0x6E86AF0` | corroborated | weapons |
| `FREEZE_ENTITY_POSITION` | `0x294E68AB82610485` | void | block128 arg0, bool32 arg1 | `0x6F641E0` | `0x6E85BA0` | corroborated | game_objects, menu_options, online_combat, online_players, online_vehicles, peds, rewind, spooner, vehicles, weapons, weather |
| `GET_ENTITY_ALPHA` | `0xB050D415E44AFE9D` | bits64 | Entity entityCandidate | `0x6F5C0C0` | `0x6E7D890` | corroborated | peds, spooner, vehicles |
| `GET_ENTITY_ANIM_CURRENT_TIME` | `0x61D7758C9D8ADFC7` | float32 | block128 arg0, Hash32 dict, bits32 clip | `0x6F6B990` | `0x6E8D460` | corroborated | animations |
| `GET_ENTITY_BONE_INDEX_BY_NAME` | `0x3893EDB145357016` | bits64 | Entity entityCandidate, uint32 arg1 | `0x6F69DD0` | `0x6E8B930` | corroborated | menu_options, natives, online_combat, online_players, online_session, rewind, spooner |
| `GET_ENTITY_CAN_BE_DAMAGED` | `0x0D0FFA028A20618C` | bool | Entity entityCandidate | `0x6F64FB0` | `0x6E86BB0` | corroborated | spooner, vehicles, weapons |
| `GET_ENTITY_COORDS` | `0x6C660BB25792A0F9` | Vector3 | Entity entity, bool32 ignoreVehicle | `0x6F5D2E0` | `0x6E7EB20` | verified-high | esp, game_objects, menu_options, online_players, player, relationships, spooner |
| `GET_ENTITY_HEALTH` | `0x158C3F087DC97878` | int32 | Entity entity | `0x6F5D3F0` | `0x6E7EC30` | verified-high | natives, online_session, outfits, peds, rewind, weapons |
| `GET_ENTITY_HEIGHT_ABOVE_GROUND` | `0x5F709C16F2C4A451` | float32 | Entity entityCandidate, bits32 arg1 | `0x6F6CD60` | `0x6E8E620` | verified-medium | sky, vehicles |
| `GET_ENTITY_MASS` | `0xA558E927B96DD88C` | float32 | Entity entityCandidate | `0x6F5B990` | `0x6E7D1E0` | exe-behaviour | online_combat, weapons |
| `GET_ENTITY_MAX_HEALTH` | `0x92E8F3C3EA28A89F` | integer | Entity entity | `0x6F62670` | `0x6E83F40` | verified-high | rewind |
| `GET_ENTITY_PROOFS` | `0x05EF7715930F2528` | bits64 | Entity entityCandidate | `0x6F5DF30` | `0x6E7F770` | corroborated | menu_effects, portals, spooner, weapons |
| `GET_ENTITY_ROTATION` | `0x3CD34B701F635079` | Vector3 | Entity entity, bits32 rotationOrder | `0x6F60530` | `0x6E81D70` | verified-medium | rewind, spooner |
| `GET_ENTITY_ROTATION_VELOCITY` | `0x9749C5EA51F1FB46` | Vector3 | Entity entityCandidate | `0x6F6BD50` | `0x6E8D820` | model-listed | online_combat, online_session, online_vehicles, portals, rewind |
| `GET_ENTITY_SPEED` | `0x5ACC207E04945AEF` | float32 | Entity entity | `0x6F5C270` | `0x6E7DA40` | corroborated | game_objects, weapons |
| `GET_ENTITY_SPEED_VECTOR` | `0x95BE623A0D24F67E` | Vector3 | Entity entityCandidate, bits32 relative | `0x6F64340` | `0x6E85D00` | corroborated | menu_effects, menu_options, natives, peds, player, portals, sky, vehicles |
| `GET_ENTITY_VELOCITY` | `0x27306B56B7FA2D4E` | Vector3 | Entity entityCandidate, bits32 arg1 | `0x6F60640` | `0x6E81E80` | hash-proven | online_combat, online_session, online_vehicles, rewind, weather |
| `HAS_COLLISION_LOADED_AROUND_ENTITY` | `0xAD4630A3414E9FF6` | bool | Entity entityCandidate | `0x6F72040` | `0x6E93690` | corroborated | online_vehicles |
| `HAS_COLLISION_LOADED_AROUND_POSITION` | `0xEC63BA54940423B9` | bool | block128 arg0 | `0x6F73ED0` | `0x6E95520` | corroborated | online_session, teleport |
| `HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY` | `0xEEBC537984918413` | bool | Entity entityCandidate, block128 arg1, bits32 arg2, bits32 arg3 | `0x6F6FCF0` | `0x6E91230` | corroborated | online_combat, online_session, peds, weapons |
| `IS_ENTITY_DEAD` | `0x18AFB44582A4E077` | bool | Entity entityCandidate | `0x6F5B5B0` | `0x6E7CD80` | corroborated | online_vehicles |
| `IS_ENTITY_FROZEN` | `0xA848BFF0F7C2B682` | bool | Entity entityCandidate | `0x6F5C660` | `0x6E7DD80` | listing-guess | online_vehicles |
| `IS_ENTITY_IN_AIR` | `0xB68DFF497791C813` | bool | Entity entityCandidate | `0x6F5BD00` | `0x6E7D4D0` | corroborated | online_vehicles, player, sky |
| `IS_ENTITY_IN_WATER` | `0x53BB98DC221A3EDA` | bool | block128 arg0 | `0x6F5E260` | `0x6E7FAA0` | corroborated | menu_options, online_session, online_vehicles, sky, vehicles |
| `IS_ENTITY_OCCLUDED` | `0x7B9BA9DBEBFE7717` | bool | Entity entityCandidate | `0x6F5F300` | `0x6E80B40` | corroborated | esp |
| `IS_ENTITY_ON_SCREEN` | `0x272487E09EC3EA2A` | bool | Entity entityCandidate | `0x6F5F670` | `0x6E80EB0` | corroborated | natives, online_session |
| `IS_ENTITY_PLAYING_ANIM` | `0x593B6EB7211B62A3` | bool | block128 arg0, Hash32 dict, bits32 clip, byte flags | `0x6F63630` | `0x6E85000` | corroborated | animations, bodyguards, peds, spooner |
| `IS_ENTITY_STATIC` | `0x5F09479E79B97520` | bool | Entity entityCandidate | `0x6F5C940` | `0x6E7E060` | corroborated | online_vehicles |
| `IS_ENTITY_TOUCHING_ENTITY` | `0xB3C37BDC65DCFB59` | bool | Entity entityCandidate, block128 arg1 | `0x6F676B0` | `0x6E892B0` | corroborated | online_combat |
| `IS_ENTITY_UPSIDEDOWN` | `0xBE5526B5EF621C25` | bool | Entity entityCandidate | `0x6F62940` | `0x6E84310` | corroborated | vehicles |
| `IS_ENTITY_VISIBLE` | `0x805BFB3500369134` | bool | Entity entityCandidate | `0x6F5E3A0` | `0x6E7FBE0` | corroborated | menu_options, peds, weather |
| `REMOVE_ALL_NO_COLLISION_ENTITIES` | `0xFB9CDD3093F62E7C` | void | Entity entityCandidate | `0x6F70A80` | `0x6E91FB0` | exe-ghidra-medium | bodyguards, spooner |
| `REMOVE_MODEL_HIDE` | `0x8909DEC5C0C7567A` | void | block128 arg0, bits32 arg1, bits64 arg2, bool32 arg3 | `0x6F5E460` | `0x6E7FCA0` | corroborated | menu_effects |
| `RESET_ENTITY_ALPHA` | `0xB88626548BB4610B` | void | Entity entityCandidate | `0x6F5F860` | `0x6E810A0` | corroborated | menu_options, online_session, online_vehicles, peds, spooner, vehicles |
| `SET_CAN_BE_ENTERED_BY_PLAYER` | `0x5A45C32091206DB5` | void | Entity entityCandidate, bool32 toggle | `0x6F5BF90` | `0x6E7D760` | exe-ghidra-consensus-3 | vehicles |
| `SET_ENTITY_ALPHA` | `0xE2618458F20896D4` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x6F5CA20` | `0x6E7E140` | corroborated | menu_options, online_session, online_vehicles, peds, rewind, spooner, vehicle_spawn |
| `SET_ENTITY_ANGULAR_VELOCITY` | `0x6C024422F1CAC1EA` | void | Entity entityCandidate, block128 arg1 | `0x6F64820` | `0x6E86420` | model-verified | menu_options, online_combat, online_players, online_session, online_vehicles, peds, portals, rewind, spooner, vehicles |
| `SET_ENTITY_AS_MISSION_ENTITY` | `0xF7D1A79123E63D77` | void | block128 arg0, bool32 arg1, bool32 arg2 | `0x6F6B500` | `0x6E8CF50` | corroborated | natives, vehicles |
| `SET_ENTITY_CAN_BE_DAMAGED` | `0x46F179E0F2F92ADD` | void | Entity entityCandidate, bits32 canBeDamaged | `0x6F65820` | `0x6E87420` | corroborated | online_players, player, weapons |
| `SET_ENTITY_CAN_BE_DAMAGED_BY_RELATIONSHIP_GROUP` | `0x79B61FEAF10E504E` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x6F73860` | `0x6E94EB0` | corroborated | online_players |
| `SET_ENTITY_COLLISION` | `0xF6BAC47309907DF6` | void | Entity entityCandidate, bits32 arg1, bits32 arg2, bits32 arg3 | `0x6F62A10` | `0x6E843E0` | corroborated | menu_options, natives, online_players, online_session, peds, rewind, spooner, vehicles, weather |
| `SET_ENTITY_COMPLETELY_DISABLE_COLLISION` | `0xB7EC78A51FA7F137` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x6F76C60` | `0x6E982A0` | corroborated | natives, peds, portals, vehicle_spawn |
| `SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET` | `0xA3DF0FC3F6E71CA9` | void | block128 arg0, block128 arg1, float32 arg2, bits32 arg3, bits32 arg4, float32 arg5 | `0x6F753E0` | `0x6E96A20` | listing-guess | online_players, teleport |
| `SET_ENTITY_COORDS_NO_OFFSET` | `0x53E25C7ADC65CCAE` | void | block128 arg0, block128 arg1, bool32 arg2, bool32 arg3, bool32 arg4, float32 arg5 | `0x6F69AE0` | `0x6E8B640` | corroborated | game_objects, menu_options, movement, natives, online_players, online_vehicles, peds, player, portals, spooner, vehicles, weather |
| `SET_ENTITY_DYNAMIC` | `0x09931CBB0403BB8C` | void | Entity entityCandidate, bits32 arg1 | `0x6F5F910` | `0x6E81150` | corroborated | online_vehicles, peds, rewind, spooner |
| `SET_ENTITY_GHOSTED` | `0x26DDBE5C164B6E62` | void | Entity entityCandidate, bits32 arg1 | `0x6F76E00` | `0x6E98440` | estimate low | animations |
| `SET_ENTITY_HAS_GRAVITY` | `0x5EF7C058F31248D7` | void | Entity entityCandidate, bits32 arg1 | `0x6F639A0` | `0x6E85370` | corroborated | peds |
| `SET_ENTITY_HEADING` | `0xBA3B9AE430D463F9` | void | Entity entityCandidate, float32 degrees | `0x6F5FA60` | `0x6E812A0` | corroborated | first_person, menu_options, movement, natives, online_players, online_session, online_vehicles, peds, portals |
| `SET_ENTITY_HEALTH` | `0x742054EA53D89812` | void | Entity entityCandidate, int32 arg1, block128 arg2, bits32 arg3, bits32 arg4 | `0x6F5E690` | `0x6E7FED0` | verified-medium | menu_options, online_players, outfits, peds, rewind, weapons |
| `SET_ENTITY_INVINCIBLE` | `0x3BD903475A3C78C9` | void | Entity entityCandidate, bool32 toggle | `0x6F63A70` | `0x6E85440` | verified-medium | bodyguards, menu_options, online_players, online_vehicles, peds, player, portals, rewind, spooner, vehicles |
| `SET_ENTITY_NO_COLLISION_ENTITY` | `0x7DDC3C721FC840F9` | void | Entity entityCandidate, block128 arg1, bits32 arg2 | `0x6F6D830` | `0x6E8F0F0` | corroborated | movement, online_session, spooner |
| `SET_ENTITY_PROOFS` | `0x9076F4470511F663` | void | block128 entity, bits32 proofs, bool32 arg2 | `0x6F5EA90` | `0x6E802D0` | verified-medium | menu_effects, online_look, player, portals, weapons |
| `SET_ENTITY_ROTATION` | `0x0121BBE16337CEB2` | void | Entity entityCandidate, block128 rot, bits32 order, bits32 arg3 | `0x6F61090` | `0x6E829D0` | corroborated | portals, rewind, spooner |
| `SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION` | `0x09FD360B8BF34B0C` | void | Entity entityCandidate, bits32 arg1 | `0x6F7A970` | `0x6E9BFA0` | corroborated | bodyguards, teleport, vehicle_spawn, world_map |
| `SET_ENTITY_VELOCITY` | `0x91692E90E3664484` | void | Entity entityCandidate, block128 velocity | `0x6F61490` | `0x6E82DD0` | corroborated | game_objects, menu_options, movement, natives, online_players, online_vehicles, peds, sky, spooner, teleport, vehicles |
| `SET_ENTITY_VISIBLE` | `0x37B27ED0E86B4B03` | void | Entity entityCandidate, bits32 arg1 | `0x6F60110` | `0x6E81950` | corroborated | menu_options, online_players, online_session, peds, player, portals, weapons, weather |
| `SET_PED_AS_NO_LONGER_NEEDED` | `0xC9AB631CDA6A22BD` | void | bits64 arg0 | `0x6F6C5E0` | `0x6E8DEA0` | corroborated | bodyguards |
| `SET_VEHICLE_AS_NO_LONGER_NEEDED` | `0xBE729DC69D64058B` | void | bits64 arg0 | `0x6F6C6D0` | `0x6E8DF90` | corroborated | natives, online_session, peds |

## EVENT

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `EVENT_FLUSH_ALL_EVENT_TRACKERS` | `0x391E1C575270DBDB` | void | Entity entityCandidate | `0x6F59060` | `0x6E7A8A0` | listing-guess | rewind |
| `EVENT_FLUSH_PED_RESPONSE_EVENT_TRACKER` | `0x727BF12A5A3630B2` | void | Entity entityCandidate | `0x6F59C30` | `0x6E7B500` | exe-behaviour-medium | rewind |
| `REMOVE_ALL_SHOCKING_EVENTS` | `0xD546F23B2B85E973` | void | bool32 arg0 | `0x6F57B80` | `0x6E79290` | corroborated | peds, rewind |
| `SUPPRESS_AGITATION_EVENTS_NEXT_FRAME` | `0xAC6DFA7D490B7DAE` | void | - | `0x6F58D00` | `0x6E7A540` | model-verified | peds, rewind |
| `SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME` | `0xB1B1B1967B66B052` | void | - | `0x6F59930` | `0x6E7B200` | corroborated | peds, rewind |

## FIRE

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_EXPLOSION_WITH_USER_VFX` | `0xC5985661AC45DA60` | void | block128 arg0, bits32 arg1, bits32 arg2, float32 arg3, bool32 arg4, bits32 arg5, float32 arg6 | `0x6F55D00` | `0x6E775A0` | corroborated | menu_options, peds, weapons |
| `ADD_OWNED_EXPLOSION` | `0x9B2B2FE927B56E85` | void | Entity owner, block128 pos, bits32 type, float32 damage, bits32 audible, bits32 invisible, float32 shake | `0x6F54B00` | `0x6E763A0` | hash-proven | faces, peds, weapons |
| `IS_ENTITY_ON_FIRE` | `0x31DA83C1E4283C8E` | bool | Entity entityCandidate | `0x6F54230` | `0x6E75AA0` | corroborated | menu_options, online_session, online_vehicles, peds, rewind, spooner |
| `START_ENTITY_FIRE` | `0x5BB297DD3B238BE7` | void | Entity entityCandidate, float32 arg1, bits32 arg2, bits32 arg3 | `0x6F54400` | `0x6E75C70` | corroborated | animations, menu_options, online_combat, online_look, peds, spooner, weapons |
| `STOP_ENTITY_FIRE` | `0x3BF3E1677C6F8AE2` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x6F54310` | `0x6E75B80` | corroborated | menu_options, online_look, online_session, online_vehicles, peds, rewind, spooner |

## GRAPHICS

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_BLOOD_POOLS_FOR_PED` | `0x0C1416C020317316` | void | Entity entityCandidate | `0x6F4F920` | `0x6E71190` | listing-guess | peds |
| `CLEAR_TIMECYCLE_MODIFIER` | `0x29CB6E04F1C0B50D` | void | - | `0x6F84040` | `0x6EA5810` | corroborated | sky, weapons |
| `DISABLE_ENTITYMASK` | `0x5C23C2F2A366875D` | void | - | `0x6F80410` | `0x6EA1CB0` | corroborated | esp |
| `DISABLE_LODLIGHTS` (or `_DISABLE_FAR_ARTIFICIAL_LIGHTS`) | `0x953D811632D7B1D0` | void | bool32 arg0 | `0x6F80110` | - | exe-behaviour+list-medium | - |
| `DOES_PARTICLE_FX_LOOPED_EXIST` | `0x9E1770D5622A500A` | bool | bits32 arg0 | `0x6F4EAA0` | `0x6E6FB70` | corroborated | natives |
| `DRAW_BINK_MOVIE` | `0xC55C0C33D58CEC75` | void | int32 arg0, float32 arg1, float32 arg2, float32 arg3, float32 arg4, float32 arg5, bits32 arg6, bits32 arg7, bits32 arg8, bits32 arg9 | `0x6F7F960` | `0x6EA1140` | inferred-high | menu_draw |
| `DRAW_LIGHT_WITH_RANGE` | `0xF206D80B2D261FB3` | void | block128 arg0, bits32 arg1, bits32 arg2, bits32 arg3, float32 arg4, float32 arg5 | `0x6F80860` | `0x6EA2100` | corroborated | camera, first_person, menu_effects, peds, portals, rewind, vehicle_paint, vehicles |
| `DRAW_SCRIPT_SPRITE_WITH_UV` | `0x9F47B86CD5A28148` | void | Hash64 dict, bits32 texture, float32 x, float32 y, float32 width, bits32 height, float32 heading, int32 red, int32 green, int32 blue, bits32 alpha, float32 u1, float32 arg12, float32 u2, float32 arg14 | `0x6F7F5F0` | `0x6EA0DD0` | exe-ghidra-consensus | menu_draw |
| `ENABLE_ENTITYMASK` | `0x85AB03EB0552DC21` | void | - | `0x6F80160` | `0x6EA1970` | corroborated | esp |
| `FORCE_FINISH_ANIMPOSTFX_STACKHASH` (or `FORCE_EXPOSURE_READBACK`) | `0x03A0BBFA38903B3D` | void | bits32 arg0 | `0x6F8B570` | `0x6EACF20` | iter2-medium | esp |
| `IS_ANIMPOSTFX_STACKHASH_PLAYING` (or `_ANIMPOSTFX_IS_STACKHASH_PLAYING`) | `0x651F95D81107C58A` | bool | bits32 effect | `0x6F8B430` | `0x6EACDE0` | exe-ghidra-medium | esp |
| `PLAY_ANIMPOSTFX_STACKHASH` (or `_ANIMPOSTFX_PLAY_TAG`) | `0x4750A74C6472A2B3` | void | bits32 effect | `0x6F88760` | `0x6EAA000` | exe-ghidra-medium | esp |
| `REMOVE_DECALS_FROM_VEHICLE` | `0x28D1EA2EEAD34512` | void | Entity entityCandidate | `0x6F50DF0` | `0x6E72660` | model-verified | online_session, vehicles |
| `REMOVE_PARTICLE_FX` | `0x863676D6BA6A670A` | void | unknown ptfxHandle, unknown unused | `0x6F4E940` | `0x6E6F990` | corroborated | natives |
| `REMOVE_PARTICLE_FX_IN_RANGE` | `0x359DC497784A6FA1` | void | block128 arg0, float32 arg1 | `0x6F4F1F0` | `0x6E705E0` | corroborated | rewind, vehicles |
| `SET_LIGHTS_INTENSITY_FOR_ENTITY` | `0x53A80D1BF83F0785` | void | Entity entityCandidate, float32 arg1 | `0x6F86F00` | `0x6EA86A0` | listing-guess | spooner |
| `SET_PARTICLE_FX_LOOPED_COLOUR` | `0x9E39EF33DC678603` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4 | `0x6F4F140` | `0x6E70530` | corroborated | menu_effects, weather |
| `SET_PARTICLE_FX_LOOPED_FAR_CLIP_DIST` | `0x25F5285564FB2B8E` | void | bits32 arg0, float32 arg1 | `0x6F50610` | `0x6E71E80` | corroborated | weather |
| `SET_PARTICLE_FX_LOOPED_OFFSETS` | `0x36B017C42C5B56A0` | void | bits32 arg0, block128 arg1, block128 arg2 | `0x6F4F320` | `0x6E70B50` | corroborated | weather |
| `SET_PARTICLE_FX_LOOPED_SCALE` | `0x672F6C48E561E3F2` | void | bits32 arg0, float32 arg1 | `0x6F4EEA0` | `0x6E70200` | corroborated | natives |
| `SET_PARTICLE_FX_NON_LOOPED_COLOUR` | `0x9A885CA49F47A412` | void | float32 arg0, float32 arg1, float32 arg2 | `0x6F50B00` | `0x6E72370` | corroborated | menu_effects |
| `SET_TIMECYCLE_MODIFIER_BY_HASH` (or `SET_TIMECYCLE_MODIFIER`) | `0xDF6B189FEBC2F881` | void | bits32 arg0 | `0x6F87970` | `0x6EA9110` | r2-medium | sky, weapons |
| `SET_TIMECYCLE_MODIFIER_STRENGTH` | `0x3AB3C0C80248B363` | void | float32 arg0 | `0x6F88150` | `0x6EA99F0` | corroborated | sky, weapons |
| `START_PARTICLE_FX_NON_LOOPED_ON_ENTITY_BONE` | `0x57CE79C1E5D77DA6` | bits64 | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x6F50FE0` | `0x6E72850` | iter1-high | menu_effects |
| `START_PTFX_LOOPED_AT_COORD` | `0x98DF1D7AC33CD18C` | int32 | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8 | `0x6F4F030` | `0x6E70390` | exe-behaviour-medium | faces, weather |
| `START_PTFX_LOOPED_ON_ENTITY_BONE` | `0x4F8D9BFB6F7973B3` | int32 | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x6F50510` | `0x6E71D80` | exe-behaviour-medium | menu_effects |
| `TRIGGER_PARTICLE_FX_NON_LOOPED_AT_COORD` | `0xAEF262DAD70A4BA1` | bits64 | unknown effectName, unknown coords, unknown rot, unknown scale, unknown xAxis, unknown yAxis, unknown zAxis, unknown arg7, unknown arg8 | `0x6F4F730` | `0x6E70F60` | exe-ghidra-medium | natives, online_combat |
| `USE_PARTICLE_FX_ASSET` | `0x3DCB22ED5EF24F80` | void | bits32 assetNameHash | `0x6F4F880` | `0x6E710B0` | corroborated | natives, online_combat |

## HUD

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `SET_BLIP_SCALE` | `0x84D05DA82C78BBE9` | bits64 | int32 arg0, float32 arg1 | `0x7115090` | `0x702F870` | corroborated | world_map |
| `SET_NEW_WAYPOINT_AT_COORD` | `0x43D5F41AED047FF0` | void | float32 arg0, float32 arg1, float32 arg2, bits32 arg3 | `0x71165A0` | `0x7030D80` | exe-behaviour-medium | online_players, relationships |
| `TEXT_BLOCK_IS_LOADED` | `0xDBAB40D05DCF1C47` | bits64 | bits32 textBlock | `0x7110690` | `0x702ABD0` | verified-medium | vehicles |
| `TEXT_BLOCK_REQUEST` | `0x0AEFBBF666EBA88C` | bool | bits32 arg0 | `0x71104A0` | `0x702A8C0` | exe-behaviour+list-signature-differs | vehicles |
| `UI_PROMPT_ALLOW_PROMPT_TYPE` | `0x81B7D300CAD6E34D` | void | bits32 type, bits32 allow | `0x7095190` | `0x6FB15A0` | exe-ghidra-consensus-3 | sky |

## INTERIOR

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ACTIVATE_INTERIOR_ENTITY_SET` | `0xEE3128C6E8B2F554` | void | int32 arg0, bits32 arg1, bits32 arg2, bool32 arg3 | `0x6FD79D0` | `0x6EF7830` | corroborated | world_map |
| `DEACTIVATE_INTERIOR_ENTITY_SET` | `0xF85AE000CC47E5D3` | void | int32 interior, bits32 entitySetHash, bits32 remove | `0x6FD8510` | `0x6EF83F0` | corroborated | world_map |
| `GET_INTERIOR_AT_COORDS` | `0xA3B96F8F322C9361` | bits64 | block128 arg0 | `0x6FD8050` | `0x6EF7EA0` | corroborated | game_objects, sky, teleport |
| `GET_INTERIOR_FROM_ENTITY` | `0xA89B909E4BE89767` | int32 | Entity entity | `0x6FD88D0` | `0x6EF87B0` | verified-medium | first_person |
| `IS_INTERIOR_ENTITY_SET_ACTIVE` | `0xEDA0A7BDCD7EF35D` | bool | int32 arg0, bits32 arg1 | `0x6FD7F80` | `0x6EF7DD0` | corroborated | world_map |
| `PIN_INTERIOR_IN_MEMORY` | `0x4097FE9742C2CC15` | void | int32 arg0 | `0x6FD81E0` | `0x6EF8030` | corroborated | sky, teleport |
| `UNPIN_INTERIOR` | `0x7EB09FAAF802E5F4` | void | int32 arg0 | `0x6FD7660` | `0x6EF7440` | corroborated | sky, world_map |

## INVENTORY

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `APPLY_INVENTORY_ITEM_TO_PED` | `0x33E80177B03DA5B6` | bool | unknown ped, unknown itemKey, unknown itemKeyFlags, unknown modeFlag | `0x6FACBF0` | `0x6ECEE10` | exe-ghidra-adjudicated | online_players, outfits, peds |
| `INVENTORY_APPLY_ITEM_COLLECTION` (or `INVENTORY_TRANSACTION_COMMIT`) | `0x0F6ED769F4BE5742` | int32 | bits32 collectionIndex | `0x6FE1F00` | `0x6F01E10` | exe-ghidra-consensus | inventory, weapons |
| `INVENTORY_COMPARE_GUIDS` (or `INVENTORY_TRANSACTION_ADD_OP`) | `0x3478D513180FEE2F` | bits64 | uint32 arg0, pointer arg1 | `0x6FE8EB0` | `0x6F08E20` | context+layout | inventory, weapons |
| `INVENTORY_CREATE_ITEM_COLLECTION_BY_SLOT` (or `INVENTORY_TRANSACTION_BEGIN`) | `0x63DA4F4BDF9233AA` | bits64 | bits32 arg0, bits32 arg1, bits32 arg2 | `0x6FE3B90` | `0x6F03AA0` | exe-behaviour-medium | inventory, weapons |
| `INVENTORY_DESTROY_ITEM_COLLECTION` (or `INVENTORY_TRANSACTION_ABORT`) | `0x9BD7612F1564857B` | bool | uint32 collectionIndex | `0x6FE3DA0` | `0x6F03CB0` | exe-ghidra-medium | inventory, weapons |
| `INVENTORY_EQUIP_ITEM_WITH_GUID` | `0x7AD89F2F8CBCEE1D` | int32 | bits32 arg0, pointer arg1, bits32 arg2, bits32 arg3 | `0x6FE6370` | `0x6F06250` | listing-guess | weapons |
| `INVENTORY_GET_CHILDREN_IN_SLOT_COUNT` | `0x60C53ABAFCC11B47` | bits64 | bits32 arg0, pointer arg1, bits32 arg2 | `0x6FEB350` | `0x6F0B2C0` | corroborated | weapons |
| `INVENTORY_GET_CHILDREN_IN_SLOT_ITEM` (or `_INVENTORY_GET_INVENTORY_ITEM_EQUIPPED_IN_SLOT`) | `0x4DA0A53541FEDA8E` | bool | bits32 arg0, pointer arg1, bits32 arg2, bits32 arg3, pointer arg4 | `0x6FE5510` | `0x6F053F0` | exe-behaviour-medium | weapons |
| `INVENTORY_VALIDATE_ITEM_LIST` | `0xDB7F6CAE1493F80E` | bits64 | bits32 inventoryId, pointer items | `0x6FE23E0` | `0x6F022F0` | exe-ghidra-consensus | inventory, weapons |

## ITEMDATABASE

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ITEMDATABASE_GET_DEFAULT_ITEM_SLOT` (or `_GET_DEFAULT_ITEM_SLOT_INFO`) | `0xA827E8BD9BAD4E2C` | int32 | unknown item, unknown container, unknown arg2 | `0x6FF8960` | `0x6F16D50` | exe-ghidra-medium | vehicle_paint |
| `ITEMDATABASE_GET_ITEM_MAX_COUNT_IN_SLOT` (or `_GET_ITEM_SLOT_MAX_COUNT`) | `0x1D895AB517F1AF41` | bits64 | unknown arg0, unknown arg1, unknown arg2 | `0x6FF4360` | `0x6F13050` | exe-ghidra-medium | vehicle_paint |
| `ITEMDATABASE_IS_BUNDLE_VALID` | `0x916359D1BCF77ED5` | bool | unknown arg0, unknown arg1 | `0x6FF1160` | `0x6F10A70` | listing-guess | vehicle_paint |

## LAW

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `CLEAR_PED_LAW_JURISDICTION` | `0x0E31A388B1913533` | void | Entity entityCandidate, bits32 jurisdiction | `0x6FC01A0` | `0x6EE1EC0` | exe-ghidra-consensus-3 | player |
| `CLEAR_PED_LAW_RECORDS_FOR_FACTION` | `0xA69A47FF7FACE4E7` | void | unknown arg0, unknown faction, unknown arg2, unknown arg3 | `0x6F940C0` | `0x6EB5F80` | exe-ghidra-medium | player |
| `DISCARD_CRIMES_OF_PED` | `0x26C0FED09E467C98` | void | Entity entityCandidate | `0x6FC1E60` | `0x6EE3B90` | estimate low | player |
| `FORGET_PED_MEMORY_OF_ENTITY` | `0x308436E3C5EA8917` | void | Entity entityCandidate, block128 arg1 | `0x6FB97B0` | `0x6EDB260` | iter2-medium | rewind |
| `GET_WANTED_INCIDENT_FOR_PED` | `0xC6083B9EAAA46238` | bits64 | Entity entityCandidate, bits32 arg1, bool32 arg2 | `0x6FBDF40` | `0x6EDFBD0` | exe-behaviour-medium | natives |
| `GET_WANTED_INCIDENT_INFO` | `0x0D1C6CB33404B6AE` | bits32 | bits32 arg0, pointer arg1, bits32 arg2 | `0x6FBFEF0` | `0x6EE1A80` | exe-behaviour-medium | player |

## MAP

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `BLIP_ADD_FOR_COORDS` | `0x09692FFDAAB262AC` | int32 | bits32 arg0, block128 arg1 | `0x7112F00` | `0x702D6A0` | corroborated | peds, vehicles, world_map |
| `BLIP_ADD_FOR_ENTITY` | `0x2591839EDC08B3D0` | bits64 | bits32 arg0, Entity arg1, uint32 arg2, bits32 arg3, block128 arg4, bits32 arg5 | `0x7113090` | `0x702D8C0` | corroborated | peds, vehicles |
| `BLIP_ADD_FOR_RADIUS` | `0x15C345EFBC2ED6F4` | bits64 | bits32 arg0, block128 arg1, float32 arg2, bits32 arg3 | `0x7114060` | `0x702E760` | inferred-high | weather |
| `BLIP_ADD_STYLE` | `0x665C250F429D2678` | bits64 | int32 arg0, bits32 arg1 | `0x7112CC0` | `0x702D3D0` | listing-guess | world_map |
| `BLIP_SET_TEXT` | `0x6D506409F43F5177` | void | int32 arg0, bits64 arg1 | `0x71179B0` | `0x7032350` | exe-behaviour-medium | world_map |
| `BLIP_SET_TEXT_BY_HASH` | `0xDDBB343E2839E45E` | void | int32 blip, bits32 textLabel | `0x7114F20` | `0x702F700` | exe-ghidra-medium | peds, vehicles |
| `DOES_BLIP_EXIST` | `0xBF7F4C4E327D05E8` | bool | bits32 blip | `0x7114620` | `0x702ECB0` | corroborated | vehicles |
| `GET_BLIP_FROM_ENTITY` | `0x4292902F92D3BE57` | bits64 | Entity entityCandidate, bits32 arg1 | `0x7113F70` | `0x702E670` | corroborated | vehicle_spawn |
| `REMOVE_BLIP` | `0xB8555AB50D3C3625` | void | pointer blip | `0x7113D60` | `0x702E620` | corroborated | world_map |
| `SET_BLIP_COORDS` | `0x1DC2B631B0098B0A` | bits64 | int32 arg0, block128 arg1 | `0x7114910` | `0x702F040` | corroborated | peds, vehicles, world_map |
| `SET_BLIP_SPRITE` | `0xF812ADA38B08B2CD` | void | int32 arg0, bits32 arg1, bits32 arg2 | `0x7114A60` | `0x702F190` | corroborated | missions, natives, online_players, weather |

## MISC

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_MAP_STATE_REQUEST` | `0xEB259A73699446F5` | void | bits32 arg0, bits32 arg1, bits32 arg2, bits32 arg3, bits32 arg4, bits32 arg5, float32 arg6, bits32 arg7 | `0x6F9DF80` | `0x6EBF8C0` | exe-behaviour-medium | world_map |
| `CLEAR_STATE_FLAG_OF_CONTENT_LOCATION` | `0xC663AE0D5D968A80` | void | bits32 arg0, uint32 arg1 | `0x6F378F0` | `0x6E56BA0` | iter2-high | world_map |
| `CONDITION_DEACTIVATE` | `0x622C67FF3C2BDB16` | bool | bits32 arg0 | `0x6F25E50` | `0x6E45FF0` | iter2-medium | relationships |
| `CONDITION_IS_ACTIVE` | `0xD0D3FDB70A5FEE95` | bool | bits32 arg0 | `0x6F25B40` | `0x6E45CE0` | iter2-high | relationships |
| `COPY_APPEARANCE_OF_PED_TO_OUTFIT_COLLECTION` | `0xC4A66B60B1AB2291` | bits64 | block128 ped, bits32 outfitCollection | `0x6FB3BC0` | `0x6ED5BF0` | verified-high | outfits |
| `COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT` | `0xFE3B247C095DE5E5` | byte | bits32 character, bits32 outfitCollection, bits32 outfit | `0x6FB3D40` | `0x6ED5D70` | verified-high | outfits |
| `COPY_PED_OUTFIT_TO_COLLECTION` | `0xB50C7619AE6B8700` | unknown | block128 ped, bits32 outfitCollection | `0x6FB2990` | `0x6ED49C0` | verified-medium | bodyguards, online_players, outfits, portals, rewind |
| `DELETE_INCIDENT` | `0x9551F511A302F0F2` | void | bits32 arg0 | `0x6FC4C80` | `0x6EE6760` | corroborated | player |
| `FIND_CLOSEST_LOCATION_OF_TYPE_WITH_FLAG` | `0xD55CEF67E43D72EB` | bits32 | block128 coords, float32 radius, bits32 type, bool32 flag | `0x6F39500` | `0x6E587B0` | exe-ghidra-consensus | relationships |
| `FORCE_LIGHTNING_FLASH` | `0xAEF05F7FC9624A4D` | void | - | `0x6FC8AC0` | `0x6EEA490` | corroborated | peds |
| `FORCE_LIGHTNING_STRIKE_AT_COORDS` (or `_FORCE_LIGHTNING_FLASH_AT_COORDS`) | `0x2E86A683986BCAC8` | void | block128 arg0 | `0x6FD00D0` | `0x6EF12E0` | exe-ghidra-medium | weather |
| `GET_APPEARANCE_OF_OUTFIT_COLLECTION` | `0xAFA09F8BEEEE7FB7` | composite | bits32 outfitCollection | `0x6FB5900` | `0x6ED7860` | estimate low | online_players |
| `GET_DEFAULT_OUTFIT_COLLECTION_FOR_PERSCHAR` (or `REQUEST`) | `0x9FB536C1F4096ED3` | bits32 | bits32 perschar, bits32 outfit, bits32* outEntryHash | `0x6FB74B0` | `0x6ED9110` | verified-medium | outfits |
| `GET_FRAME_TIME` | `0xEB31C3C7A18DFDD6` | float32 | - | `0x6FC4550` | `0x6EE6130` | verified-high | first_person, menu_options, movement, natives, peds |
| `GET_GAME_TIMER` | `0x582C0998B0981713` | int32 | - | `0x6FC4590` | `0x6EE6170` | verified-high | animations |
| `GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD` | `0x9CE61954D5D63565` | bits64 | block128 arg0, bits32* arg1, bits64 arg2 | `0x6FCFE30` | `0x6EF1040` | corroborated | first_person, world_map |
| `GET_LOCATION_BLIP_COORDS` | `0x47BC079321F54746` | Vector3 | bits32 arg0, bits32 arg1 | `0x6F358B0` | `0x6E54B60` | exe-behaviour-medium | relationships |
| `HAS_OUTFIT_REQUEST_LOADED` | `0xFCB8DFE9665755DB` | bool | bits64 requestHandleLow, bits32 requestHandleHigh | `0x6FADD30` | `0x6ECFF50` | iter2-medium | menu_options, online_players, outfit_files, outfits, peds, portals, weapons |
| `INSERT_OUTFIT_COLLECTION_ITEM` | `0x702229C7017811F7` | bits64 | bits32 collection, bits64 item | `0x6FAF1D0` | `0x6ED1340` | verified-medium | online_players, outfit_files, outfits |
| `IS_INCIDENT_VALID` | `0x2BEDDB95C60D4E45` | bool | bits32 arg0, bits32 arg1 | `0x6FC5700` | `0x6EE71E0` | corroborated | player |
| `RELEASE_OUTFIT_COLLECTION` | `0x8D7FC24751107432` | void | bits32 outfitCollection | `0x6FAEEA0` | `0x6ED1010` | verified-high | bodyguards, online_players, outfit_files, outfits, peds, player, portals, rewind, spooner |
| `REMOVE_MAP_STATE_REQUEST` | `0xE52EA7D1124F58AF` | void | bits32 arg0, bits32 arg1, bool32 arg2 | `0x6F9ECD0` | `0x6EC0610` | exe-behaviour-medium | world_map |
| `REMOVE_OUTFIT_COLLECTION_ITEM` | `0x015459341C6A1F83` | bits64 | bits32 outfitCollection, bits32 kit | `0x6FB1940` | `0x6ED3970` | exe-behaviour-medium | outfits |
| `REQUEST_OUTFIT_COLLECTION` | `0xF3C87E2F9F2FF6B1` | bits32 | - | `0x6FAEFA0` | `0x6ED1110` | verified-medium | bodyguards, online_players, outfits, portals, rewind |
| `SET_CURR_WEATHER_STATE` | `0x5E2192A205C1C357` | void | bits32 arg0, bits32 arg1, float32 arg2, bits32 arg3 | `0x6FC57E0` | `0x6EE72C0` | corroborated | online_session, weather |
| `SET_DISCOVERED_CONTENT_LOCATION` | `0x480014E54CD33903` | void | bits32 arg0, bits32 arg1 | `0x6F36AC0` | `0x6E55D70` | iter2-high | world_map |
| `SET_STATE_FLAG_OF_CONTENT_LOCATION` | `0xF7049FB4CE6EA969` | void | bits32 arg0, uint32 arg1 | `0x6F36EA0` | `0x6E56150` | iter1-medium | world_map |
| `SET_TIME_SCALE` | `0xAF7AB7A9697D509F` | void | float32 level | `0x6FC4840` | `0x6EE6420` | corroborated | time_effects, vehicles, weapons, weather |
| `SET_UNLOCKED_FOR_GUID` | `0x7467DC6EF5A16C74` | void | block128 arg0, bool32 arg1 | `0x71CC990` | `0x70E9260` | estimate low | world_map |
| `SET_WEATHER_TYPE` | `0x01F6A4A5A6E8B0E5` | void | bits32 arg0, bits32 arg1, bits32 arg2, bits32 arg3, float32 arg4, bits32 arg5, bits32 arg6 | `0x6FC52E0` | `0x6EE6DC0` | verified-high | weather |
| `SHOOT_SINGLE_BULLET_BETWEEN_COORDS` | `0x389F90D37989AB34` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8 | `0x6FC89D0` | `0x6EEA3A0` | corroborated | menu_options, online_combat |
| `SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY` | `0xF485D0741C588BD1` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x6FCF830` | `0x6EF0A40` | corroborated | natives, online_combat, online_players |

## MOBILE

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `GET_MOBILE_PHONE_STATE_FOR_PED` | `0xA0567FFC02A30D36` | int32 | Entity entityCandidate | `0x70151A0` | `0x6F32470` | exe-behaviour-medium | missions |

## OBJECT

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `CLOSE_DOOR` | `0xA1F27C0D57E673AA` | void | bits64 arg0, bool32 arg1, byte arg2 | `0x6F10140` | `0x6E31D10` | exe-behaviour-medium | missions |
| `DELETE_OBJECT` | `0x78DD3D9C6CE6EBD9` | void | bits128* arg0 | `0x7017650` | `0x6F34960` | corroborated | peds |
| `FIX_OBJECT_FRAGMENT` | `0xB83742EA063E97EC` | void | Entity entityCandidate | `0x7018450` | `0x6F35800` | corroborated | peds, rewind |
| `GET_DOOR_OPEN_RATIO` | `0x568293CB26F4DBBC` | float32 | bits64 arg0 | `0x6F10900` | `0x6E32520` | exe-behaviour-medium | missions |
| `GET_DOOR_TARGET_OPEN_RATIO` | `0xA35FFAE3A19190C1` | float32 | bits64 arg0 | `0x6F10BA0` | `0x6E327C0` | exe-behaviour-medium | missions |
| `IS_LOCKED_DOOR` | `0x3ADEA79DDF95AD81` | bool | bits64 arg0 | `0x6F10050` | `0x6E31C20` | exe-behaviour-medium | spooner |
| `PLACE_OBJECT_ON_GROUND_PROPERLY` | `0x11DF055CA757AF15` | bool | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x701CDB0` | `0x6F3A5C0` | corroborated | spooner |
| `REMOVE_PICKUP` | `0x5132D54DCD772753` | void | block128 arg0 | `0x70178C0` | `0x6F34C70` | corroborated | rewind |
| `REQUEST_SET_DOOR_FLAGS` | `0x395269F19E3F424E` | void | bits64 door, bits32 scripted, bits32 flagsToSet, bits32 flagsMask, bits32 flagsExtra | `0x6F111F0` | `0x6E32E10` | exe-ghidra-medium | missions, spooner |
| `SET_DOOR_OPEN_RATIO` | `0xD86113579EC79365` | void | bits64 arg0, float32 arg1, bool32 arg2, byte arg3 | `0x6F118A0` | `0x6E333E0` | exe-behaviour-medium | missions |
| `SET_OBJECT_FORCE_VEHICLES_TO_AVOID` | `0x309B4C55880CC0D3` | void | block128 arg0, bits32 arg1 | `0x701E7C0` | `0x6F3BF00` | corroborated | spooner |
| `SET_OBJECT_TINT_INDEX` | `0xACDB2FCC68E25FFA` | void | block128 arg0, bits32 arg1 | `0x7018980` | `0x6F35D30` | corroborated | online_players, peds |

## PAD

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ENABLE_CONTROL_ACTION` | `0xA29B3EAACAEDDFDA` | void | unknown arg0, unknown arg1, unknown arg2 | `0x7031E00` | `0x6F4EC70` | verified-high | weapons |
| `GET_CONTROL_NORMAL` | `0xACD84A9C13C36472` | float32 | bits32 arg0, bits32 arg1 | `0x7031360` | `0x6F4E1D0` | corroborated | input |
| `SET_CONTROL_SHAKE` | `0xECA72F2AB74C7793` | void | bits32 arg0, bits32 arg1, int32 arg2 | `0x702F3B0` | `0x6F4C510` | corroborated | weather |
| `SET_CONTROL_VALUE_NEXT_FRAME` | `0x045C4FA1175DA798` | bits64 | bits32 arg0, bits32 arg1, float32 arg2 | `0x7032B60` | `0x6F4F9D0` | corroborated | natives |
| `SET_INPUT_EXCLUSIVE` | `0x11D6124E121B891A` | void | bits32 arg0, bits32 arg1 | `0x7031C70` | `0x6F4EAE0` | corroborated | natives |

## PATH

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `GET_APPROX_FLOOR_FOR_POINT` | `0xB0D1AE7ACC9AEE5C` | float32 | float32 arg0, float32 arg1 | `0x706D560` | `0x6F8A890` | corroborated | natives |
| `GET_CLOSEST_VEHICLE_NODE_WITH_HEADING` | `0x34DBCCABDC3002B3` | bool | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5 | `0x70DC760` | `0x6FF7C70` | corroborated | missions, teleport |
| `GET_POINTS_COUNT_OF_ROUTE_IN_GPS_SLOT` | `0x5A9D873E78161EBA` | int32 | byte arg0 | `0x6F4DDB0` | `0x6E6ED80` | exe-behaviour-medium | world_map |
| `GET_POINT_OF_ROUTE_IN_GPS_SLOT` | `0xD60E129B40A3CD50` | bool | byte arg0, pointer arg1, bits64* arg2 | `0x6F4D7E0` | `0x6E6E7B0` | exe-behaviour-medium | world_map |
| `GET_RANDOM_VEHICLE_NODE` | `0xBF48C5826C1F247B` | byte | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6 | `0x70DA850` | `0x6FF5C30` | corroborated | missions |
| `GET_RENDER_ROUTE_IN_GPS_SLOT` | `0xA6B3CD9B125884DC` | byte | byte slot | `0x6F4E0D0` | `0x6E6F0A0` | exe-ghidra-consensus-3 | world_map |
| `GET_ROUTE_LENGTH_IN_GPS_SLOT` | `0x8831E3130CC3E2F3` | float32 | byte arg0 | `0x6F4DE20` | `0x6E6EDF0` | exe-behaviour-medium | world_map |
| `GET_STREET_NAME_AT_COORD` | `0x4B3E1B3FD14BEF8D` | void | block128 arg0, bits32* arg1, bits32* arg2 | `0x70DB5F0` | `0x6FF6B20` | corroborated | natives |
| `HAS_ROUTE_IN_GPS_SLOT` | `0xA62271C0366ECBA9` | bool | byte arg0 | `0x6F4D700` | `0x6E6E6D0` | exe-behaviour-medium | world_map |

## PED

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_RELATIONSHIP_GROUP` | `0xD6A6DBC9C781CF9A` | bool | uint32 arg0, bits32* arg1 | `0x7059190` | `0x6F76290` | context+layout+scripthook-vi | weapons |
| `APPLY_DAMAGE_TO_PED` | `0x29C0E72B968EA831` | void | Entity entityCandidate, bits32 arg1, bits32 arg2, block128 arg3, bits32 arg4, int32 arg5 | `0x70378C0` | `0x6F54830` | corroborated | movement, natives, weapons |
| `CLEAR_PED_BLOOD_DAMAGE` | `0x5A5BA7E8701DD98A` | void | Ped ped | `0x7043C40` | `0x6F60C50` | verified-high | menu_options, peds |
| `CLEAR_PED_DAMAGE_DECAL_BY_ZONE` | `0x1033B5D5ADC38651` | void | Ped ped, bits32 zone, bits32 decalType | `0x7055E90` | `0x6F73060` | corroborated | menu_options, peds |
| `CLEAR_PED_DESIRED_LOCO_MOTION_TYPE` | `0x2705DD77A70824A4` | void | Entity entityCandidate | `0x705FD60` | `0x6F7D240` | listing-guess | animations |
| `CLEAR_PED_MELEE_ACTION_DISABLE_FLAG` | `0x5117488EEC420EA9` | void | Entity entityCandidate, bits32 flag | `0x7061D50` | `0x6F7F0A0` | exe-ghidra-medium | online_vehicles |
| `CLEAR_PED_MOVE_RATE_OVERRIDE` | `0xA61F8F084BE6748A` | void | Entity entityCandidate | `0x7053C80` | `0x6F70D10` | exe-behaviour | online_players |
| `CLEAR_RAGDOLL_BLOCKING_FLAGS` | `0x302FF5B42792EFE0` | void | Ped ped, bits32 flags | `0x7059A80` | `0x6F76C00` | verified-medium | movement |
| `DELETE_PED` | `0x066C9A3A33F10EBF` | void | bits128* arg0 | `0x7033B20` | `0x6F50990` | corroborated | game_objects |
| `FORCE_PED_DEATH` | `0xA2BACC75E3178AAF` | void | Entity entityCandidate, block128 arg1, bits32 arg2 | `0x7038430` | `0x6F553A0` | listing-guess | online_session |
| `FORCE_PED_MOTION_STATE` | `0xB0A8F2350D769A2F` | bits64 | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4 | `0x7043EC0` | `0x6F60ED0` | corroborated | natives |
| `GET_CURRENT_TARGET_FOR_PED` | `0x6BFF5F4A3299015D` | block128 | Entity entityCandidate | `0x6F2FB10` | `0x6E4EE50` | corroborated | natives |
| `GET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE` | `0xF5F81D30CBD8EC18` | float32 | Entity entityCandidate, uint32 arg1 | `0x7059DB0` | `0x6F76F30` | exe-behaviour-medium | online_players |
| `GET_MELEE_TARGET_FOR_PED` | `0xED6802C6E75C1611` | block128 | Entity entityCandidate | `0x7046CA0` | `0x6F63A40` | corroborated | movement, online_session, weapons |
| `GET_PED_BONE_COORDS` | `0xBF1794B1E83F8039` | Vector3 | Ped ped, bits32 boneId, block128 offset | `0x703D7C0` | `0x6F5A770` | corroborated | menu_effects |
| `GET_PED_CONFIG_FLAG` | `0x376D4AEC811ACEE7` | bits64 | Ped ped, uint32 flagId | `0x703D8F0` | `0x6F5A8A0` | verified-medium | peds, player, weapons |
| `GET_PED_DRUNK_LEVEL` | `0xBC408BA01CA9B0AA` | bits64 | Ped pedCandidate | `0x703DB70` | `0x6F5AB20` | exe-behaviour-medium | relationships |
| `GET_PED_GRAPPLE_STATE` | `0x68E5597FDCEE0EA2` | int32 | Ped pedCandidate | `0x7042040` | `0x6F5F120` | corroborated | animations, online_session, peds |
| `GET_PED_GROUP_INDEX` | `0x4B18598A0E9D1ECC` | composite | Ped pedCandidate | `0x703DC40` | `0x6F5ABF0` | corroborated | bodyguards, menu_options, peds |
| `GET_PED_HEALTH_STATE` | `0x7B4746AD264EF619` | bits64 | Ped pedCandidate | `0x70406B0` | `0x6F5D630` | exe-behaviour-medium | menu_options, peds, spooner |
| `GET_PED_IS_BEING_GRAPPLED` | `0x4A74FBEAC42030DA` | bool | Ped pedCandidate | `0x704B180` | `0x6F681F0` | corroborated | online_look |
| `GET_PED_KNOCKED_OFF_HAT` (or `_GET_PED_LAST_DROPPED_HAT`) | `0x625203BDE08EB185` | composite | Ped pedCandidate | `0x7047680` | `0x6F64630` | exe-ghidra-medium | natives |
| `GET_PED_MAX_HEALTH` | `0x17CDB10CB8FF5BE9` | integer | Ped ped | `0x703C8E0` | `0x6F59890` | corroborated | menu_options, online_players, online_session, outfits, peds, weapons |
| `GET_PED_MODE` | `0xC70D608404473FE8` | bits64 | Ped pedCandidate | `0x7034040` | `0x6F50F50` | exe-ghidra-consensus | natives |
| `GET_PED_RELATIONSHIP_GROUP_HASH` | `0x9D26A0FB82422FB7` | bits64 | Ped pedCandidate | `0x705C570` | `0x6F796B0` | corroborated | bodyguards, natives, online_vehicles, outfits, peds, player, rewind, spooner, weapons, world_map |
| `GET_RELATIONSHIP_BETWEEN_PEDS` | `0xF1508EDE145A52C5` | bits64 | Entity entityCandidate, Entity arg1 | `0x7059FB0` | `0x6F77130` | corroborated | player |
| `GET_SEAT_PED_IS_USING` | `0xDDD5FF1AB18934A8` | bits64 | Entity entityCandidate | `0x6EECD00` | `0x6E0EE80` | corroborated | menu_options, online_players, online_session |
| `GET_VEHICLE_PED_IS_ENTERING` | `0x27C85A0306D96E51` | composite | Vehicle vehicleCandidate, bool32 arg1 | `0x6EF1EA0` | `0x6E14040` | corroborated | online_session, rewind, vehicles |
| `GET_VEHICLE_PED_IS_USING` | `0xE5D157829F6B52FE` | Vehicle | Ped ped, bool32 flag | `0x6EEEB50` | `0x6E10CC0` | corroborated | animations, menu_options, outfits, peds, vehicles, weapons |
| `IS_PED_AIMING` | `0x4A3021953243129D` | bool | Ped pedCandidate | `0x7035C50` | `0x6F52C60` | exe-behaviour-medium | movement |
| `IS_PED_A_COP` | `0xCC532654BF7AE433` | bool | Ped pedCandidate | `0x6FB9280` | `0x6EDAD30` | exe-ghidra-consensus | online_players |
| `IS_PED_A_PLAYER` | `0x73934974EDACB3CB` | bool | Ped pedCandidate | `0x7036F70` | `0x6F53EE0` | corroborated | emotes, peds |
| `IS_PED_BEING_STUNNED` | `0x4BEC7117B045331C` | bool | Ped pedCandidate, bits32 arg1 | `0x70410F0` | `0x6F5E100` | corroborated | online_combat |
| `IS_PED_GETTING_INTO_A_VEHICLE` | `0xA8DDB87144F9D4D4` | bool | Ped pedCandidate | `0x6EF2460` | `0x6E14600` | corroborated | peds |
| `IS_PED_HUMAN` | `0x566D8862467FF9E2` | bool | Ped pedCandidate | `0x70343C0` | `0x6F512D0` | corroborated | emotes, movement, online_look, weapons |
| `IS_PED_IN_COMBAT` | `0x9959D871B7A60E03` | bool | Ped pedCandidate, Entity arg1 | `0x6F2CA30` | `0x6E4BED0` | corroborated | online_session, peds, weapons |
| `IS_PED_JUMPING` | `0xFF5F4068312543A6` | bool | Ped pedCandidate | `0x70373F0` | `0x6F54360` | corroborated | online_session, peds |
| `IS_PED_MALE` | `0x8B7745B99260A055` | bool | Ped pedCandidate | `0x7033D40` | `0x6F50C50` | corroborated | online_look |
| `IS_PED_ON_FOOT` | `0x4C80A64DFE011982` | bool | Ped pedCandidate | `0x7035ED0` | `0x6F52EE0` | corroborated | emotes |
| `IS_PED_PERFORMING_MELEE_ACTION` | `0x0667F0282335E6E2` | bool | Ped pedCandidate, int32 arg1, bits32 arg2 | `0x7056FF0` | `0x6F741C0` | corroborated | movement |
| `IS_PED_RAGDOLL` | `0xA7E3A4AAB81B1688` | bool | Ped ped | `0x70374D0` | `0x6F54440` | verified-high | animations, movement, online_look, online_session, peds, weapons |
| `IS_PED_RELOADING` | `0x739BA6AEDB4EFF39` | bool | Ped pedCandidate | `0x703B220` | `0x6F581A0` | corroborated | movement |
| `IS_PED_SHOOTING` | `0x32F80E5ECB9E97D7` | bool | Ped pedCandidate | `0x70392E0` | `0x6F56250` | corroborated | bodyguards, online_players, online_session, portals, weapons |
| `IS_PED_SITTING_IN_ANY_VEHICLE` | `0x124601077D955A79` | bool | Ped pedCandidate | `0x6EF26F0` | `0x6E14890` | corroborated | online_session, rewind |
| `IS_PED_USING_ACTION_MODE` | `0x2F7A08BAFF18CB97` | bool | Ped pedCandidate | `0x70480B0` | `0x6F650C0` | corroborated | player |
| `IS_PED_USING_ANY_SCENARIO` | `0x7F07AEBCA854B5CF` | bool | Ped pedCandidate, bits32 arg1 | `0x70C7E20` | `0x6FE20E0` | corroborated | drone, menu_options, spooner |
| `IS_RELATIONSHIP_GROUP_ADDED` | `0xC74F6C5C007FC0BC` | bool | bits32 groupHash | `0x70640E0` | `0x6F812C0` | exe-ghidra-adjudicated | online_combat |
| `KNOCK_OFF_PED_PROP` | `0xC99EA0B790287E95` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4 | `0x703C9C0` | `0x6F59970` | corroborated | online_players |
| `KNOCK_PED_OFF_VEHICLE` | `0x83D657BEBA443458` | void | Entity entityCandidate | `0x6EEDF60` | `0x6E100D0` | corroborated | weapons |
| `PED_CLEAR_LOCO_MOTION` | `0xD45080B26CA3091B` | void | Entity entityCandidate | `0x704E8D0` | `0x6F6BA30` | listing-guess | bodyguards |
| `PED_EMOTIONAL_PRESET_LOCO_MOTION` | `0xB74A8687554FAF25` | void | Entity entityCandidate, bits32 preset, block128 targetPed, bits32 duration, bits32 flags | `0x70516E0` | `0x6F6E890` | exe-ghidra-consensus | bodyguards |
| `REMOVE_KNOCKED_OUT_STATE` | `0x604D19A4CFF22B27` | void | Entity entityCandidate | `0x705ED00` | `0x6F7C140` | exe-behaviour-medium | online_players, online_session, peds, rewind |
| `REMOVE_OUTFIT_KIT_FROM_PED` | `0xD91AA37E72B91618` | void | block128 ped, bits32 kit | `0x6FAC210` | `0x6ECE4E0` | verified-medium | online_players |
| `REMOVE_PED_FROM_GROUP` | `0x04EB943D128BFF80` | void | Entity entityCandidate | `0x7042F10` | `0x6F5FFF0` | corroborated | peds |
| `REQUEST_RAGDOLL_FOR_PED` | `0x54B629567F80CD9A` | bits64 | Ped ped, pointer request | `0x7051B20` | `0x6F6ED70` | verified-medium | movement, peds, rewind, weapons |
| `RESET_PED_DRUNKNESS` | `0x11F9F41C1A1C8E20` | void | Entity entityCandidate | `0x703A050` | `0x6F56FD0` | exe-behaviour-medium | relationships |
| `RESET_PED_MENTAL_STATE` | `0x54D7E080B8E64ED9` | void | Entity entityCandidate | `0x704EF70` | `0x6F6C150` | exe-ghidra-consensus | player |
| `RESURRECT_PED` | `0x74639FCA8E43717C` | void | Entity entityCandidate | `0x7037670` | `0x6F545E0` | corroborated | online_players, online_session, peds, rewind, weapons |
| `SET_BLOCKING_OF_NON_TEMPORARY_EVENTS` | `0x9268240B607556B2` | void | Entity entityCandidate, bits32 arg1 | `0x7064320` | `0x6F81500` | corroborated | animations, bodyguards, menu_options, online_players, online_vehicles, peds, portals, rewind, spooner |
| `SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME` | `0xBB7A09AC66EE0B5D` | void | bool32 arg0 | `0x70337B0` | `0x6F50620` | corroborated | online_session, peds, rewind |
| `SET_COMBAT_FLOAT` | `0xBE1267E300BE4B4E` | void | Entity entityCandidate, uint32 arg1, float32 arg2 | `0x6F2CDD0` | `0x6E4C270` | corroborated | bodyguards, peds |
| `SET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE` | `0x382010F8E2E729CB` | void | Entity entityCandidate, uint32 arg1, float32 arg2 | `0x705A960` | `0x6F77AA0` | exe-behaviour-medium | online_players |
| `SET_PED_ACCURACY` | `0xE2B62149851047A3` | void | Ped pedCandidate, bits32 arg1 | `0x703B740` | `0x6F586C0` | corroborated | bodyguards, peds |
| `SET_PED_AS_GROUP_MEMBER` | `0x9A24CE4A60CB7F01` | void | Ped pedCandidate, block128 arg1 | `0x7045990` | `0x6F629A0` | corroborated | bodyguards, menu_options, peds |
| `SET_PED_BRAWLING_STYLE` | `0xD7732A927457C33B` | void | Ped pedCandidate, bits32 arg1 | `0x7045E90` | `0x6F62EA0` | listing-guess | online_look, peds |
| `SET_PED_CAN_ARM_IK` | `0xEC4B37BE93C4B292` | void | Ped pedCandidate, bool32 arg1 | `0x703B800` | `0x6F58780` | corroborated | player, weapons |
| `SET_PED_CAN_BE_DRAGGED_OUT` (or `_SET_PED_CAN_BE_PULLED_OUT_OF_VEHICLE`) | `0x7407071E26401238` | void | Ped pedCandidate, bits32 arg1 | `0x705D970` | `0x6F7ADB0` | estimate low | online_vehicles |
| `SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE` | `0xE4B883B7859ACA96` | void | Ped pedCandidate, uint32 arg1 | `0x6EF5060` | `0x6E171C0` | corroborated | player |
| `SET_PED_CAN_RAGDOLL` | `0xA95AB1D54ED7C88F` | void | Ped ped, bool32 toggle | `0x703ED40` | `0x6F5BCC0` | verified-high | animations, online_players, rewind, weapons |
| `SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT` | `0x16F545DA2066C11A` | void | Ped ped, bool32 toggle | `0x7068DA0` | `0x6F861A0` | verified-medium | online_players |
| `SET_PED_CAN_TELEPORT_TO_GROUP_LEADER` | `0x4C0DB9B8D1D0BDBF` | void | Ped pedCandidate, block128 arg1, bits32 arg2 | `0x7062F70` | `0x6F801D0` | corroborated | bodyguards, peds |
| `SET_PED_CAPSULE` | `0x137CC21DC9B20A99` | void | Ped pedCandidate, float32 arg1, bool32 arg2 | `0x703A100` | `0x6F57080` | corroborated | player, portals |
| `SET_PED_COMBAT_ABILITY` | `0xC94D0257389DD3F2` | void | Ped pedCandidate, bits32 arg1 | `0x6F2E990` | `0x6E4DE30` | corroborated | bodyguards, menu_options, peds |
| `SET_PED_COMBAT_ATTRIBUTES` | `0xF86A1FE660886B8C` | void | Ped pedCandidate, uint32 arg1, bits32 arg2 | `0x6F2FDA0` | `0x6E4F0E0` | corroborated | bodyguards, menu_options, peds |
| `SET_PED_COMBAT_MOVEMENT` | `0x65042FA8B2635EFF` | void | Ped pedCandidate, bits32 arg1 | `0x6F2F1E0` | `0x6E4E520` | corroborated | bodyguards, peds |
| `SET_PED_COMBAT_RANGE` | `0x4DC1B684C39F98B8` | void | Ped pedCandidate, bits32 arg1 | `0x6F2E230` | `0x6E4D6D0` | corroborated | bodyguards, peds |
| `SET_PED_CONFIG_FLAG` | `0x40BE3B9CE6EC01B3` | void | Ped ped, uint32 flagId, bits32 value | `0x703EE80` | `0x6F5BE00` | verified-medium | animations, bodyguards, natives, online_look, peds, player, rewind, vehicles, weapons |
| `SET_PED_DAMAGE_TYPE_MODIFIER` | `0x3E81CFC1C0233E07` | void | Ped pedCandidate, uint32 damage_type, float32 modifier | `0x70554A0` | `0x6F72670` | exe-ghidra-consensus-3 | movement, peds, player |
| `SET_PED_DENSITY_MULTIPLIER_THIS_FRAME` | `0x20E10293D13ADD21` | void | float32 arg0 | `0x7065DA0` | `0x6F82F60` | model-verified | online_session, peds |
| `SET_PED_DESIRED_HEADING` | `0xD557018F55A58131` | void | Ped pedCandidate, float32 arg1 | `0x7049250` | `0x6F66260` | corroborated | portals |
| `SET_PED_DRUNKNESS` | `0xA4FB052CBF9330AA` | void | Ped pedCandidate, bool32 arg1, float32 arg2 | `0x7036950` | `0x6F538C0` | listing-guess | peds |
| `SET_PED_GRAVITY` | `0x495269F5600BB849` | void | Ped pedCandidate, bits32 arg1 | `0x703A1F0` | `0x6F57170` | corroborated | animations, peds, portals |
| `SET_PED_INTO_VEHICLE` | `0x61E3F9C208A4F29D` | void | Ped pedCandidate, block128 arg1, bits32 arg2 | `0x6EED140` | `0x6E0F2B0` | corroborated | menu_options, natives, online_players, peds, vehicles |
| `SET_PED_KEEP_TASK` | `0xF043FD1068E2C789` | void | Ped pedCandidate, bool32 arg1 | `0x703B950` | `0x6F588D0` | corroborated | bodyguards, missions |
| `SET_PED_MAX_MOVE_BLEND_RATIO` | `0xBD882D146BFE0D2D` | void | Ped pedCandidate, float32 arg1 | `0x7053340` | `0x6F703D0` | context+layout+scripthook-vi | peds |
| `SET_PED_MAX_TIME_UNDERWATER` | `0xD7261ADD945BD73A` | void | Ped pedCandidate, float32 arg1 | `0x70534C0` | `0x6F70550` | corroborated | player, vehicles |
| `SET_PED_MELEE_ACTION` | `0xC8E38BF83B750BDF` | bool | Ped pedCandidate, uint32 arg1 | `0x7057E70` | `0x6F75040` | listing-guess | animations |
| `SET_PED_MELEE_ACTION_DISABLE_FLAG` | `0x934298353F8068EE` | void | Ped pedCandidate, bits32 arg1 | `0x705F4E0` | `0x6F7C920` | exe-behaviour-medium | online_look, online_vehicles |
| `SET_PED_MIN_INJURY_LEVEL` | `0xD4284D0DB6C62766` | void | Ped pedCandidate, uint32 arg1 | `0x7049930` | `0x6F66940` | iter1-medium | player |
| `SET_PED_MIN_MOVE_BLEND_RATIO` | `0x966C42A658E1B4E8` | void | Ped pedCandidate, float32 arg1 | `0x7053630` | `0x6F706C0` | context+layout | peds |
| `SET_PED_MODE_TYPE` | `0xD1E1C64DF6DEA04F` | void | Ped pedCandidate, int32 mode, bits32 instant | `0x7035510` | `0x6F523D0` | exe-ghidra-medium | natives, online_players |
| `SET_PED_MOVE_RATE_OVERRIDE` | `0x5AF5C62EF7A407F0` | void | Ped pedCandidate, float32 arg1 | `0x7060EF0` | `0x6F7E460` | corroborated | online_players |
| `SET_PED_RELATIONSHIP_GROUP_DEFAULT_HASH` | `0xAE786617524C0DF9` | void | block128 arg0, bits32 arg1 | `0x7068770` | `0x6F85930` | corroborated | online_players |
| `SET_PED_RELATIONSHIP_GROUP_HASH` | `0x7D62226D37F58B53` | void | Ped pedCandidate, uint32 arg1 | `0x705DB90` | `0x6F7AFD0` | corroborated | bodyguards, online_players, online_vehicles, peds, player |
| `SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT` | `0xB0D524675C56D663` | void | Ped pedCandidate | `0x70CE250` | `0x6FE8610` | corroborated | animations |
| `SET_PED_USING_ACTION_MODE` | `0x1F04AC9828A5330A` | void | Ped pedCandidate, bits32 arg1, bits32 arg2 | `0x704CDC0` | `0x6F69EA0` | corroborated | player |
| `SET_RAGDOLL_BLOCKING_FLAGS` | `0x988D727BD996A138` | void | Ped ped, bits32 flags | `0x70558C0` | `0x6F72A90` | verified-medium | movement |
| `SET_RELATIONSHIP_BETWEEN_GROUPS` | `0xC8A5C85240DA1476` | void | uint32 arg0, uint32 arg1, uint32 arg2 | `0x705F830` | `0x6F7CC70` | corroborated | weapons |
| `SET_SCENARIO_PED_DENSITY_MULTIPLIER_THIS_FRAME` | `0x5E3FC76785AA9EBC` | void | float32 arg0 | `0x706ABE0` | `0x6F87E40` | corroborated | online_session, peds |
| `SET_SHOULD_PED_REACT_TO_EVENTS` | `0x560614D4B5362510` | void | Entity entityCandidate, bool32 arg1 | `0x7065DF0` | `0x6F82FB0` | iter1-medium | animations |
| `SHOOT_TRIGGER_AT_COORDS` | `0xEAAB194FB3A80D82` | Vector3 | Entity entityCandidate, block128 arg1, bits32 arg2, float32 arg3, uint32 arg4, float32 arg5 | `0x704CFB0` | `0x6F6A090` | listing-guess | movement, online_combat |
| `TRIGGER_PED_FLINCH_AT_COORD` | `0x7021A23EF6E8E590` | void | Entity entityCandidate, block128 coords, uint32 type | `0x70583B0` | `0x6F75580` | exe-ghidra-consensus | weapons |
| `WAS_PED_KNOCKED_OUT` | `0x153112DE9E89808C` | bool | Entity entityCandidate | `0x703F580` | `0x6F5C500` | corroborated | online_players, online_session, peds, rewind |

## PERSCHAR

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `GET_ACTIVE_PERSCHAR_OUTFIT_HASH` | `0x191BF9A5317725A0` | bits32 | uint32 perscharHash, bits32 stored | `0x6FADB30` | `0x6ECFD50` | verified-medium | outfits, player |
| `GET_HANDLE_OF_PERSCHAR_OUTFIT` | `0x0E21C2761D0FB0EB` | bits32 | bits32 perschar, bits32 outfit | `0x6FB1360` | `0x6ED3390` | verified-medium | outfits |
| `GET_PERSCHAR_INDEX_FROM_PED_INDEX` | `0xC2AFEF69CD5E1C47` | block128 | Ped ped | `0x7072010` | `0x6F8F260` | verified-medium | player |
| `GET_PERSCHAR_INFO_HASH` (or `VI_GET_PERSCHAR_CHARACTER_HASH`) | `0xE14D40F7F7B2B95D` | bits64 | block128 perschar | `0x7070F00` | `0x6F8E150` | verified-medium | player |
| `GET_PLAYER_PERSCHAR_DIRT_INTENSITY` | `0xD3772573BB676DDD` | float32 | bits32 perscharHash | `0x6FB7560` | `0x6ED91C0` | verified-high | natives |
| `SET_PERSCHAR_CAN_BE_KILLED` | `0x74F8B4CEE63F4C87` | void | bits32 persCharHash, bool32 toggle | `0x70747D0` | `0x6F91A90` | exe-ghidra-consensus | player |
| `SET_PERSCHAR_DIRT_INTENSITY` | `0x8F569CB89CA9B778` | void | bits32 perscharHash, float32 intensity | `0x6FB76E0` | `0x6ED9340` | verified-high | natives |

## PHYSICS

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ACTIVATE_PHYSICS` | `0x0F1DF8CF8EFCEE52` | void | block128 arg0 | `0x708F5F0` | `0x6FABA00` | corroborated | menu_options, movement, online_session, online_vehicles, spooner, vehicles |
| `SET_DISABLE_BREAKING` | `0x9DF182A4A313E57B` | void | block128 arg0, bool32 arg1 | `0x708EEF0` | `0x6FAB340` | corroborated | spooner |
| `SET_DISABLE_FRAG_DAMAGE` | `0xDE3E9304FE45C512` | void | Entity entityCandidate, bits32 arg1 | `0x708F220` | `0x6FAB640` | corroborated | spooner |

## PLAYER

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_INTERACTION_OPTION` | `0xA484B343073ABC02` | bits64 | bits32 group, bits32 verb | `0x709E180` | - | exe-ghidra-medium | - |
| `CHANGE_PLAYER_TO_PED` (or `CHANGE_PLAYER_PED`) | `0x0AB768C90340657C` | bits64 | byte player, Ped ped, bits32 arg2, bits32 arg3, bits32 arg4 | `0x707C7A0` | `0x6F99480` | verified-medium | menu_options, peds, player |
| `CLEAR_PLAYER_WANTED_LEVEL` | `0x6D738559B1B46693` | void | Entity entityCandidate | `0x6FBAD60` | `0x6EDCC50` | verified-medium | peds, player |
| `DISABLE_PLAYER_FIRING` | `0x2A060376D68F6D60` | void | unknown arg0, unknown arg1 | `0x707DF70` | `0x6F9AC50` | corroborated | movement, weapons |
| `GET_ENTITY_PLAYER_IS_FREE_AIMING_AT` | `0xF47CF152597E83EE` | bool | byte arg0, bits64 arg1 | `0x7084830` | `0x6FA16A0` | corroborated | menu_options, online_session, peds |
| `GET_HAS_INTERACTION_BEEN_COMPLETED` | `0xBBCAC00C33D6CC3C` | bits64 | bits32 arg0 | `0x709FFF0` | `0x6FBB400` | exe-behaviour-medium | natives |
| `GET_MAX_WANTED_LEVEL` | `0x1D4867B52FB3052E` | int32 | - | `0x6FBBB20` | `0x6EDD9B0` | corroborated | player |
| `GET_PARTNER_PED` (or `VI_GET_SECONDARY_PLAYER_PED`) | `0xDA47D31E9BE29968` | block128 | - | `0x707C390` | `0x6F99070` | exe-behaviour-medium | animations, bodyguards, menu_options, online_session, outfits, peds, player, portals, relationships, rewind, vehicles, weapons, weather |
| `GET_PLAYER_FITNESS_LEVEL_ENTRY` | `0x55413AD8FBD994C2` | bits64 | bits32 arg0, uint32 arg1, uint32 arg2, bits8* arg3 | `0x70AE5C0` | `0x6FC9360` | estimate low | fitness |
| `GET_PLAYER_INDEX` | `0x26A8372BB81C7A4F` | bits64 | - | `0x707C550` | `0x6F99230` | corroborated | outfits, player, weapons |
| `GET_PLAYER_SPECIAL_ABILITY_METER` (or `VI_GET_PLAYER_SPECIAL_ABILITY_AMOUNT`) | `0xCB46515410D66217` | float32 | Entity entityCandidate, int32 arg1 | `0x7087590` | `0x6FA4330` | exe-behaviour-medium | movement |
| `GET_PLAYER_TARGET_ENTITY` | `0x6637598F5199C222` | bool | byte arg0, bits64 arg1 | `0x707FC30` | `0x6F9C9A0` | corroborated | weapons |
| `GET_PLAYER_WANTED_LEVEL` | `0xF6740262543ACD06` | integer | Ped ped | `0x6FB9B40` | `0x6EDB5F0` | verified-medium | online_session, peds, player, vehicle_paint, weapons |
| `GET_RELATIONSHIP_STATE` | `0x079CC8ACD422F8FD` | bits64 | - | `0x70AF730` | `0x6FCA4D0` | exe-ghidra-consensus | relationships |
| `GET_WANTED_LEVEL_THRESHOLD` | `0x708270F8E4E5C4CA` | bits64 | bits32 arg0 | `0x6FBE9A0` | `0x6EE0640` | corroborated | player |
| `GRANT_INTERACTION` | `0x1E2183CFA8476A5B` | void | bits32 interaction | `0x70A4220` | - | exe-ghidra-consensus-3 | - |
| `IS_PLAYER_CONTROL_ON` | `0xBF3072E0CFFAE89E` | bool | bits32 arg0 | `0x709D9D0` | `0x6FB92F0` | model-verified-medium | natives |
| `IS_PLAYER_FREE_AIMING` | `0xB41E31626C906982` | bool | byte arg0 | `0x707DB30` | `0x6F9A810` | corroborated | weapons |
| `IS_SPECIAL_ABILITY_ACTIVE` | `0x82569A0F4E9DDC34` | bool | Entity entityCandidate, int32 arg1 | `0x7080F40` | `0x6F9DCB0` | corroborated | first_person, movement |
| `PLAYER_PED_ID` | `0x6471F11FF69D8A77` | Entity | - | `0x707C1D0` | `0x6F98EB0` | verified-medium | player, weapons |
| `REGISTER_INTERACTION_GROUP` | `0x4C941FA2C85614FE` | int32 | bits32 arg0, block128 arg1, block128 arg2, block128 arg3, bool32 arg4, bool32 arg5, bits32 arg6, bool32 arg7, bool32 arg8 | `0x709F050` | `0x6FBA6C0` | exe-behaviour-medium | natives |
| `SET_CHARACTER_STAT_VALUE` | `0xC9441974E6FA0BD7` | void | bits32 arg0, int32 arg1, bits32 arg2 | `0x6EE56A0` | `0x6E073E0` | exe-behaviour-medium | fitness |
| `SET_EVERYONE_IGNORE_PLAYER` | `0x76DA47ADCB9CF589` | void | Entity entityCandidate, bits32 arg1 | `0x6FBBD40` | `0x6EDDBD0` | corroborated | peds |
| `SET_MAX_WANTED_LEVEL` | `0x11DC91E6D75B42D3` | void | int32 level | `0x6FBBEA0` | `0x6EDDD30` | verified-high | online_session |
| `SET_MAX_WANTED_SCORE` (or `_SET_MAX_WANTED_LEVEL_2`) | `0xEA51341D15921F32` | void | bits32 arg0 | `0x6FBBF00` | `0x6EDDD90` | exe-behaviour | online_session, player |
| `SET_PLAYER_SPECIAL_ABILITY_METER` | `0x74C5D2DAF356C98E` | void | Entity entityCandidate, int32 arg1, float32 arg2 | `0x7087CB0` | `0x6FA4A50` | exe-behaviour-medium | movement |
| `SET_RELATIONSHIP_VALUE` | `0xE511D254B392363D` | void | int32 level, bits32 reason | `0x70AFBC0` | `0x6FCA960` | r1-high | relationships |
| `SET_RELATIONSHIP_VALUE_LOWER_BOUND` | `0x2A5FB5EBF1CD7145` | void | bits32 arg0 | `0x70AF1E0` | `0x6FC9F80` | r1-high | relationships |
| `SET_RELATIONSHIP_VALUE_UPPER_BOUND` | `0xB73A05ABFF4ED420` | void | bits32 arg0 | `0x70AF240` | `0x6FC9FE0` | r1-high | relationships |
| `SET_WANTED_LEVEL_FOR_PED` (or `VI_RAISE_PLAYER_WANTED_LEVEL`) | `0x88C97E5E37D82C5F` | void | Entity entityCandidate, bits32 arg1 | `0x6FB9F60` | `0x6EDBA10` | exe-behaviour-medium | peds, player |
| `SPECIAL_ABILITY_ACTIVATE` (or `_SPECIAL_ABILITY_SET_ACTIVATE`) | `0xD4EA5753445EBFF9` | void | Entity entityCandidate, int32 arg1 | `0x7081610` | `0x6F9E3B0` | iter1-medium | movement |
| `SPECIAL_ABILITY_DEACTIVATE` (or `_SPECIAL_ABILITY_SET_DISABLED`) | `0x10FE878A519C8447` | void | Entity entityCandidate, int32 arg1, bits32 arg2 | `0x70826A0` | `0x6F9F490` | iter1-medium | movement, online_players |
| `UNREGISTER_INTERACTION_GROUP` | `0xD00BBC05BA38C563` | void | bits32 group | `0x709F650` | `0x6FBABB0` | exe-ghidra-medium | animations |
| `VI_GET_PLAYER_CHARACTER_HASH` | `0x6BB683FC651CCE47` | bits64 | byte arg0 | `0x707C8D0` | `0x6F995B0` | exe-behaviour | outfits, player |
| `_ADD_INTERACTION_OPTION_FLAG` | `0x48226A6B6C29437C` | void | bits32 option, bool32 flag | `0x709E390` | - | exe-ghidra-medium | - |

## SHAPETEST

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `GET_SHAPE_TEST_RESULT` | `0xAEF704E212175383` | bits32 | bits32 arg0, bits32* arg1, bits64* arg2, bits64* arg3, bits64* arg4, bits32 arg5 | `0x70CF0A0` | `0x6FE9460` | corroborated | game_objects |
| `GET_SHAPE_TEST_RESULT_INCLUDING_MATERIAL` | `0xCB8BC0376085ADD5` | bits32 | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4 | `0x70D0400` | `0x6FEABB0` | model-listed | game_objects |
| `START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE` | `0x5CE1AA79C886F927` | int32 | block128 arg0, block128 arg1, bits32 arg2, block128 arg3, bits32 arg4 | `0x70D06F0` | `0x6FEADF0` | corroborated | game_objects |

## STATS

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `STAT_HUMAN_ATTRIBUTE_CHANGED` | `0xEBAF6C9480F85AE3` | void | bits32 arg0, bits32 arg1, bits32 arg2 | `0x70C1F60` | `0x6FDCB10` | iter1-medium | fitness |
| `STAT_ID_GET_FLOAT` | `0x63953AB228519363` | byte | pointer arg0, bits32* arg1 | `0x70BD830` | `0x6FD83C0` | corroborated | world_map |
| `STAT_ID_SET_INT` | `0x6A19A1115B220A20` | bool | pointer arg0, bits32 arg1 | `0x70BC4D0` | `0x6FD7060` | corroborated | fitness |
| `STAT_MODE_IS_ACTIVE` | `0x964673CA0A45364F` | bool | bits32 gameMode | `0x70BEC10` | `0x6FD97C0` | exe-ghidra-medium | relationships |

## STREAMING

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_PREFETCH_AREA` | `0xEB4BDA9D2F48B992` | void | float32 x, bits32 y, float32 radius | `0x6F7BAE0` | `0x6E9D110` | exe-ghidra-medium | portals |
| `CLEAR_FOCUS` | `0x1B6C104179335083` | void | - | `0x70D0B30` | `0x6FEB230` | corroborated | natives, peds, teleport |
| `CLEAR_HALT_DESCENT` | `0xD0C1413D14AC9171` | void | - | `0x70D5440` | `0x6FF03C0` | iter2-medium | sky |
| `DOES_ANIM_DICT_EXIST` | `0xF280EAF2AC80BB34` | bool | bits32 arg0 | `0x70D1830` | `0x6FEC450` | corroborated | animations, spooner |
| `GET_PLAYER_SWITCH_STATE` | `0xF138ABC713B17A4C` | int32 | - | `0x70D2D60` | `0x6FEDC50` | model-verified-medium | sky |
| `HAS_ANIM_DICT_LOADED` | `0xFF64BF35D8009017` | bool | Hash32 dictionaryId | `0x70D1940` | `0x6FEC560` | corroborated | animations, movement, peds |
| `HAS_MODEL_LOADED` | `0x622A2E49ED7C4747` | bool | bits64 arg0 | `0x70D0CD0` | `0x6FEB4F0` | corroborated | menu_options, natives, online_session, outfits, peds, portals, rewind, spooner, vehicle_spawn, weapons, weather |
| `HAS_NAMED_PTFX_ASSET_LOADED` | `0x6EC70A299A448D0D` | bool | bits32 arg0 | `0x70D25F0` | `0x6FED4E0` | corroborated | natives, online_combat |
| `IS_LOAD_SCENE_LOADED` | `0xA3F8F868F6F608E4` | bool | - | `0x70D2E00` | `0x6FEDCF0` | hash-proven | sky |
| `IS_MODEL_A_PED` | `0x292E82253C0F6216` | bool | Hash64 model | `0x70D2250` | `0x6FED140` | corroborated | outfits, spooner, weapons |
| `IS_MODEL_IN_CDIMAGE` | `0x8E930071290C4928` | bool | Hash64 model | `0x70D16B0` | `0x6FEC2D0` | corroborated | spooner |
| `IS_MODEL_VALID` | `0xF848F103C6D37271` | bool | Hash64 model | `0x70D1C90` | `0x6FECA20` | corroborated | outfits, spooner, weapons, weather |
| `IS_PLAYER_SWITCH_IN_PROGRESS` | `0xAD6886E212DF34E0` | bool | - | `0x70D5770` | `0x6FF0810` | verified-descriptive | sky |
| `LOAD_SCENE_START_SPHERE` (or `NEW_LOAD_SCENE_START_SPHERE`) | `0x40D0E830AEC0755A` | byte | block128 arg0, float32 arg1, bits32 arg2 | `0x70D5340` | `0x6FF02C0` | hash-proven | sky, teleport |
| `LOAD_SCENE_STOP` (or `NEW_LOAD_SCENE_STOP`) | `0x63C1863CA574FEE6` | void | - | `0x70D2450` | `0x6FED340` | hash-proven | menu_effects, sky |
| `RELEASE_IPL_HASH` | `0x7B6347106A32EFAD` | void | bits64 iplHash | `0x70D2800` | `0x6FED6F0` | exe-ghidra-consensus-3 | world_map |
| `REMOVE_ANIM_DICT` | `0xAC5CC2B9B89CEBAF` | void | Hash32 dict | `0x70D0D30` | `0x6FEB550` | corroborated | animations |
| `REMOVE_IPL_HASH` (or `REMOVE_IPL`) | `0x4BFEB469A5C1A308` | void | bits64 arg0 | `0x70D1E60` | `0x6FECBF0` | hash-proven | world_map |
| `REQUEST_ADDITIONAL_COLLISION_AT_COORD` | `0xAF2E76B07C5728E9` | void | block128 arg0 | `0x70D1280` | `0x6FEBCE0` | corroborated | teleport |
| `REQUEST_ANIM_DICT` | `0xCDE06B4B579D5D52` | void | Hash32 dictionaryId | `0x70D12E0` | `0x6FEBD40` | corroborated | animations, movement, peds |
| `REQUEST_COLLISION_AT_COORD` | `0x9D5FCC36F5C8DF0E` | void | block128 arg0 | `0x70D23B0` | `0x6FED2A0` | corroborated | natives |
| `REQUEST_IPL_HASH` | `0x85651925A68983A5` | void | bits64 arg0 | `0x70D1FF0` | `0x6FECE10` | hash-proven | world_map |
| `REQUEST_MODEL` | `0x9DB903CF05D701C5` | void | unknown arg0, unknown arg1 | `0x70D1E10` | `0x6FECBA0` | corroborated | bodyguards, menu_options, missions, natives, online_session, outfits, peds, player, spooner, vehicle_spawn, weapons, weather |
| `REQUEST_NAMED_PTFX_ASSET` | `0x43F2B1700D4DCAC4` | void | bits32 arg0 | `0x70D2140` | `0x6FECF60` | corroborated | natives |
| `SET_FOCUS_POS_AND_VEL` | `0x99BABF1DDA091077` | void | unknown arg0, unknown arg1 | `0x70D1AF0` | `0x6FEC880` | corroborated | first_person, teleport, world_map |
| `SET_MODEL_AS_NO_LONGER_NEEDED` | `0xD742B065B5269106` | void | bits64 arg0 | `0x70D6590` | `0x6FF1680` | corroborated | bodyguards, menu_options, natives, online_session, outfits, peds, player, spooner, weapons, weather |
| `SET_SWITCH_TARGET_POS_AND_HEADING` | `0x288922A148E0F895` | void | block128 arg0, float32 arg1 | `0x70D1EB0` | `0x6FECC40` | exe-behaviour-medium | sky |
| `START_PLAYER_SWITCH_LONG` | `0x4FE0642E29F94E2F` | void | pointer arg0 | `0x70D3050` | `0x6FEDFD0` | iter1-medium | sky |
| `STOP_PLAYER_SWITCH` | `0xF96536DD12A0B022` | void | - | `0x70D24F0` | `0x6FED3E0` | verified-descriptive | sky |

## TASK

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `CLEAR_PED_TASKS` | `0xE9500D321E10C3ED` | void | bits64 arg0, bits64 arg1, bool32 arg2 | `0x711DB30` | `0x7038560` | corroborated | animations, bodyguards, online_look, online_players, online_session, peds |
| `CLEAR_PED_TASKS_ADVANCED` | `0x73B08EDD443F0130` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5 | `0x71293E0` | `0x70442A0` | exe-behaviour-medium | animations, drone, faces, menu_options, missions, natives, peds, vehicles |
| `CLEAR_PED_TASKS_IMMEDIATELY` | `0x834CDF67555CB075` | void | Entity entityCandidate, bits32 arg1, bits32 arg2 | `0x7135E20` | `0x7050F50` | corroborated | animations, online_players, online_session, outfits, peds, player, rewind, teleport, weapons |
| `DOES_SCENARIO_POINT_EXIST` | `0x69186B2E7BEB8A53` | bool | bits64 arg0 | `0x70C77B0` | `0x6FE1A70` | hash-proven | rewind |
| `GET_SCENARIO_TYPE_OF_POINT_PED_IS_USING` (or `_GET_SCENARIO_POINT_TYPE_PED_IS_USING`) | `0xAA78625DD2FA8E44` | int32 | Entity entityCandidate | `0x70C8510` | `0x6FE27D0` | exe-ghidra-medium | online_session, spooner |
| `GET_SCRIPT_TASK_STATUS` | `0x79CD772A880E4147` | bits32 | unknown ped, unknown taskNumber, unknown unused | `0x712C240` | `0x70471C0` | verified-medium | animations |
| `IS_PED_RUNNING_TASK_ITEM_INTERACTION` | `0x0742F4121381B7F0` | bool | block128 arg0, bool32 arg1 | `0x7145D20` | `0x70610E0` | corroborated | online_session, peds |
| `PLAY_ENTITY_SCRIPTED_ANIM` | `0xB818030E885E113A` | void | Entity entity, bits64 animationData | `0x713E140` | `0x7059390` | corroborated | animations, movement |
| `SET_DRIVE_TASK_CRUISE_SPEED` | `0x82CE26F7A3647B42` | void | Entity entityCandidate, float32 arg1 | `0x7134F40` | `0x70501F0` | corroborated | bodyguards |
| `STOP_ANIM_TASK` | `0x2BF15FF56800C95E` | void | block128 ped, Hash32 dict, bits32 clip, float32 blend | `0x711D1C0` | `0x7037BF0` | corroborated | movement |
| `TASK_ACHIEVE_HEADING` | `0x6780E0C26C46C5C8` | void | block128 arg0, float32 arg1, bits32 arg2 | `0x7129CD0` | `0x7044B80` | corroborated | online_players, peds |
| `TASK_CLIMB` | `0xBCAEED0E7626033D` | void | bits64 arg0, bits64 arg1 | `0x711A570` | `0x7035030` | corroborated | online_players |
| `TASK_COMBAT_ANIMAL_CHARGE_PED` | `0x30660C9711C55BEB` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3 | `0x7139420` | `0x7054460` | corroborated | peds |
| `TASK_COMBAT_PED` | `0xF8453B7B0E991B7B` | void | block128 arg0, block128 arg1, bits32 arg2, bits32 arg3, bits32 arg4, bits32 arg5 | `0x711BF30` | `0x7036A30` | corroborated | bodyguards, menu_options, online_session, peds, rewind, spooner |
| `TASK_COWER` | `0x716F71EAC14E0161` | void | block128 arg0, int32 arg1, block128 arg2, bits32 arg3 | `0x711A9C0` | `0x7035480` | corroborated | online_session, peds, weather |
| `TASK_ENTER_VEHICLE` | `0xB92F63573DF1AF55` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5 | `0x6EECBE0` | `0x6E0ED60` | corroborated | online_session, online_vehicles, peds, weather |
| `TASK_FLEE_COORD` | `0x40B49B1BA7BD7DB7` | void | block128 arg0, block128 arg1, bits32 arg2, bits64 arg3 | `0x711E9F0` | `0x7039420` | corroborated | weather |
| `TASK_FLEE_PED` | `0x9202831602BAE8A5` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3 | `0x711C8C0` | `0x70372F0` | corroborated | online_combat, peds, rewind |
| `TASK_FOLLOW_TO_OFFSET_OF_ENTITY` | `0xCA847381CFB51BD1` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x713C070` | `0x70571B0` | corroborated | peds |
| `TASK_GO_STRAIGHT_TO_COORD` | `0xB0E190742894A84B` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x71308A0` | `0x704BAD0` | corroborated | online_players |
| `TASK_GO_STRAIGHT_TO_COORD_RELATIVE_TO_ENTITY` | `0x1FBF2ED19E1C9F48` | void | block128 arg0, Entity arg1, block128 arg2, float32 arg3, int32 arg4, bits32 arg5 | `0x714BD10` | `0x7067260` | corroborated | peds |
| `TASK_GO_TO_COORD_WHILE_AIMING_AT_COORD` | `0xC7A4753FEECEA54C` | void | block128 arg0, block128 arg1, block128 arg2, float32 arg3, float32 arg4, bits32 arg5, bits32 arg6, bits32 arg7, block128 arg8 | `0x7146230` | `0x70615F0` | corroborated | online_players |
| `TASK_GO_TO_ENTITY` | `0x14F2E77D95F8EDBA` | void | block128 arg0, Entity arg1, int32 arg2, float32 arg3, float32 arg4 | `0x71219A0` | `0x703C540` | corroborated | menu_options, peds |
| `TASK_GO_TO_ENTITY_WHILE_AIMING_AT_ENTITY` | `0x2CADEF1668B9A779` | void | block128 arg0, Entity arg1, Entity arg2, float32 arg3, float32 arg4, bits32 arg5, bits32 arg6, bits32 arg7 | `0x7148D00` | `0x7064240` | hash-proven | bodyguards |
| `TASK_JUMP` | `0xFB1F984EF51BF79E` | void | bits64 arg0, bits64 arg1 | `0x711A130` | `0x7034BF0` | corroborated | online_players, peds |
| `TASK_KNOCKED_OUT` | `0xF5B6A5D706FBD80F` | void | block128 arg0, bits32 arg1, bits32 arg2 | `0x7121CF0` | `0x703C880` | corroborated | animations, online_session |
| `TASK_LEAVE_ANY_VEHICLE` | `0xC090DDB8AFB2AB20` | void | block128 arg0, bits32 arg1, bits32 arg2 | `0x712D810` | `0x70488C0` | corroborated | peds, weather |
| `TASK_LEAVE_VEHICLE` | `0x5B6F41FD2C24319E` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5 | `0x7125E90` | `0x7040990` | corroborated | online_players |
| `TASK_PUT_PED_DIRECTLY_INTO_GRAPPLE` | `0x776285A45FA0C0DF` | void | bits64 arg0 | `0x7143E20` | `0x705F0B0` | corroborated | animations |
| `TASK_PUT_PED_DIRECTLY_INTO_MELEE` | `0x789001C6E3932EB5` | void | bits64 arg0 | `0x713ED30` | `0x7059F70` | corroborated | animations |
| `TASK_SHARK_CIRCLE_COORD` | `0xE2890029CD45BC3A` | void | block128 arg0, block128 arg1, float32 arg2, float32 arg3 | `0x712F1F0` | `0x704A400` | layout | online_players, vehicles |
| `TASK_STAND_STILL` | `0x126CE6A66E641EC1` | void | block128 arg0, int32 arg1 | `0x7122410` | `0x703CFA0` | corroborated | menu_options, online_players |
| `TASK_START_SCENARIO_AT_POSITION` | `0xCB50C32EB2E09E03` | void | block128 arg0, uint32 arg1, block128 arg2, float32 arg3, int32 arg4, bits32 arg5, bits32 arg6, bits32 arg7, float32 arg8, bits32 arg9 | `0x7146620` | `0x7061B90` | corroborated | weapons |
| `TASK_START_SCENARIO_IN_PLACE_HASH` | `0xEDD6EAB0ADB4ABC9` | void | block128 arg0, bits32 arg1, bits32 arg2, bool32 arg3, bits32 arg4, float32 arg5, bool32 arg6 | `0x7142870` | `0x705DB00` | corroborated | animations, drone, faces, online_session, peds, rewind |
| `TASK_TURN_PED_TO_FACE_ENTITY` | `0xEEACAC53A52DC2BF` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5 | `0x71358C0` | `0x70509F0` | corroborated | online_session, peds |
| `TASK_USE_SCENARIO_POINT` | `0xB4957DE3332519CD` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9, unknown arg10 | `0x712F500` | `0x704A710` | corroborated | rewind |
| `TASK_VEHICLE_DRIVE_TO_DESTINATION` | `0xEBCABA7C80DBE5F2` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6, unknown arg7, unknown arg8, unknown arg9 | `0x7144460` | `0x705F6F0` | corroborated | menu_options, missions |
| `TASK_VEHICLE_DRIVE_WANDER` | `0x62CC82FFB7FEBD6A` | void | block128 arg0, Entity arg1, float32 arg2, bits32 arg3, bits32 arg4 | `0x7133B20` | `0x704EDC0` | corroborated | online_session, peds, spooner |
| `TASK_VEHICLE_ESCORT` | `0xA0CFDBFFF0591B48` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3, unknown arg4, unknown arg5, unknown arg6 | `0x7128670` | `0x70434E0` | corroborated | bodyguards |
| `TASK_VEHICLE_GO_TO_ENTITY` | `0x6031E80E0CB40FCC` | void | unknown arg0, unknown arg1, unknown target, unknown speed, unknown drivingStyle, unknown distance | `0x71454E0` | `0x70608A0` | exe-ghidra-medium | peds, spooner |
| `TASK_VEHICLE_TEMP_ACTION` | `0x4CC61ED63BD62311` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3 | `0x7131580` | `0x704C7C0` | corroborated | online_vehicles, vehicles |
| `TASK_WANDER_STANDARD` | `0xD8B095E444631F88` | void | block128 arg0, float32 arg1, bits32 arg2 | `0x712BA20` | `0x70468D0` | corroborated | online_session, weapons |
| `TASK_WANDER_WITH_FLAGS` | `0x503859E25F493741` | void | block128 arg0, float32 arg1, bits32 flags | `0x712DFE0` | `0x70491B0` | exe-ghidra-consensus-3 | menu_options, peds, rewind, vehicles, weather |

## TXD

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `REQUEST_STREAMED_TXD` | `0x4B9BA7B224E42F80` | void | unknown arg0, unknown arg1 | `0x71193B0` | `0x7033BE0` | corroborated | natives |

## UIEVENTS

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `EVENTS_UI_NOTIFY_FIELD_CHANGED` | `0x635B9DBEC306DF1D` | void | bits64 field | `0x71604F0` | `0x707B990` | exe-behaviour-medium | flash_ui |

## UNLOCK

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `UNLOCK_IS_UNLOCKED` | `0x49FBF18A3B499F38` | bits64 | unknown arg0, unknown arg1 | `0x7156420` | `0x7071A50` | corroborated | vehicle_paint |
| `UNLOCK_IS_VISIBLE` | `0x8A50F6947A775EB4` | bits64 | unknown arg0, unknown arg1 | `0x7156220` | `0x7071850` | corroborated | vehicle_paint |

## VEHICLE

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_MOD_ITEM_TO_VEHICLE` (or `ADD_VEHICLE_RECIPE`) | `0xF8D9720AB9633C40` | void | Vehicle veh, bits32 token | `0x7193A60` | `0x70AF590` | iter2-medium | bodyguards, natives, online_vehicles, rewind, vehicle_paint, vehicle_spawn, vehicles |
| `APPLY_VEHICLE_PRESET_BY_HASH` (or `SET_VEHICLE_PRESET`) | `0x6641A3E95C5A9BCF` | void | Vehicle veh, bits32 preset_hash | `0x71B2DF0` | `0x70CEA90` | exe-ghidra-consensus-3 | natives, online_session, vehicles |
| `ATTACH_VEHICLE_TO_TRAILER` | `0x7423906E9A963923` | void | Entity entityCandidate, block128 arg1, float32 arg2 | `0x71A4530` | `0x70C0200` | inferred-high | bodyguards, spooner, teleport, vehicles |
| `CLEAR_NAMED_VEHICLE_CONTROL_INPUT` | `0x7DA10FE89C13A666` | void | Entity entityCandidate, bits32 inputName, uint32 mode, bits32 arg3 | `0x71A4670` | `0x70C0340` | exe-ghidra-consensus-3 | peds, spooner |
| `CONTROL_LANDING_GEAR` | `0xEA900015AEBAFFA7` | void | block128 arg0, bits32 arg1 | `0x7198BA0` | `0x70B4640` | model-verified | online_session, online_vehicles |
| `DETACH_VEHICLE_FROM_TRAILER` | `0xC2AA01AE86445C34` | void | Entity entityCandidate | `0x71AACA0` | `0x70C6940` | model-verified | bodyguards, vehicles |
| `DOES_VEHICLE_HAVE_ANY_TAG` | `0x1A15286F2D390FFA` | bool | Vehicle vehicleCandidate, pointer tags | `0x71A49F0` | `0x70C06C0` | exe-ghidra | vehicle_paint |
| `EXPLODE_VEHICLE` | `0x13A896288A231261` | void | unknown arg0, unknown arg1, unknown arg2, unknown arg3 | `0x7192A70` | `0x70AE400` | corroborated | online_session, online_vehicles, peds, vehicles |
| `GET_CONVERTIBLE_ROOF_STATE` | `0xB0FD0B996326BA85` | bits64 | Entity entityCandidate | `0x71A7230` | `0x70C2D30` | exe-behaviour+list | online_session, online_vehicles |
| `GET_CURRENT_VEHICLE_ITEM` (or `GET_VEHICLE_LOOK_SET_HASH`) | `0xDE8970004F3DF5DE` | bits64 | Vehicle veh | `0x71A72F0` | `0x70C2DF0` | exe-behaviour-medium | vehicle_paint |
| `GET_IS_VEHICLE_ENGINE_RUNNING` | `0xD33613CFE552CF8A` | bits64 | Entity entityCandidate | `0x71AEC20` | `0x70CA800` | model-verified | online_session, online_vehicles |
| `GET_ITEM_VARIANT` | `0x3B68CCEB6494CEB8` | bits64 | uint32 arg0 | `0x71BD650` | `0x70D95F0` | estimate low | vehicle_paint |
| `GET_LANDING_GEAR_STATE` | `0xE0A329F24C24000F` | bits64 | Entity entityCandidate | `0x719C030` | `0x70B7B60` | model-verified | online_session, online_vehicles |
| `GET_LAST_DRIVEN_VEHICLE` | `0x4696A1E656B0C1F5` | block128 | - | `0x719F040` | `0x70BAB40` | hash-proven | bodyguards, game_objects, peds, radio, rewind, vehicles, weapons, weather |
| `GET_PED_IN_VEHICLE_SEAT` | `0x8F49AC9944BF22DD` | Ped | Vehicle vehicle, int32 seatIndex | `0x719CAF0` | `0x70B8560` | corroborated | vehicle_paint |
| `GET_VEHICLE_BODY_HEALTH` | `0x81CC3E91BDEEC47A` | float32 | block128 arg0 | `0x719F5F0` | `0x70BB0F0` | corroborated | natives, online_session, online_vehicles, vehicles |
| `GET_VEHICLE_DIRT_LEVEL` | `0x08DEC77710F86AAA` | float32 | Vehicle vehicleCandidate | `0x719CC50` | `0x70B86C0` | model-verified | online_session, online_vehicles, vehicles |
| `GET_VEHICLE_ENGINE_HEALTH` | `0xBC4DDF7E6F240053` | float32 | block128 arg0 | `0x71A5580` | `0x70C1250` | corroborated | natives, online_session, online_vehicles, vehicles, weather |
| `GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS` | `0xEA19D1F9563AA0E3` | bits64 | Vehicle vehicleCandidate | `0x71AB1D0` | `0x70C6E70` | corroborated | missions, online_players, peds, weapons |
| `GET_VEHICLE_TRAILER_VEHICLE` | `0x613CF8BE307985DC` | bool | Vehicle vehicleCandidate, bits64 arg1 | `0x71ABB70` | `0x70C7660` | corroborated | vehicles |
| `GET_VEHICLE_TYRES_CAN_BURST` | `0x04A118052839F2CC` | bool | Vehicle vehicleCandidate | `0x71A8CA0` | `0x70C4840` | model-verified | vehicles |
| `IS_NITROUS_ACTIVE` | `0x6A3A984C13B3B0E7` | bool | Entity entityCandidate | `0x71A5800` | `0x70C14D0` | iter1-official | first_person |
| `IS_THIS_MODEL_A_TRAIN` | `0x3E120E8B03F73707` | bool | bits64 arg0 | `0x7197AF0` | `0x70B3580` | corroborated | vehicles |
| `IS_TRAILER_ATTACHED` | `0x1595C752D7F33290` | bool | Entity entityCandidate | `0x719D6F0` | `0x70B9160` | exe-ghidra-consensus | bodyguards, spooner |
| `IS_VEHICLE_ALARM_ACTIVATED` | `0xBADBA0A62170658B` | bool | Vehicle vehicleCandidate | `0x71A9040` | `0x70C4BE0` | model-verified-medium | online_session, vehicles |
| `IS_VEHICLE_ATTACHED_TO_TRAILER` | `0xC427798F0A4DD78D` | bool | Vehicle vehicleCandidate | `0x71B2200` | `0x70CDE70` | model-verified-medium | bodyguards, online_vehicles, vehicles |
| `IS_VEHICLE_A_CONVERTIBLE` | `0x4393C2F18484220C` | bool | Vehicle vehicleCandidate, bits32 arg1 | `0x71A2E40` | `0x70BEA60` | inferred-high | online_vehicles |
| `IS_VEHICLE_BEING_BROUGHT_TO_HALT` (or `_IS_VEHICLE_BROUGHT_TO_HALT`) | `0xFC25F193BFBAD843` | bool | block128 arg0 | `0x71B5B00` | `0x70D17A0` | iter1-official | online_vehicles |
| `IS_VEHICLE_DOOR_BROKEN` | `0xFD52CBFD168644A9` | bool | Vehicle vehicleCandidate, bits32 arg1 | `0x719D7C0` | `0x70B9230` | iter1-high | online_session, online_vehicles |
| `IS_VEHICLE_DOOR_FULLY_OPEN` | `0xC3856EF8851E6EEB` | bool | Vehicle vehicleCandidate, bits32 arg1 | `0x71A58D0` | `0x70C15A0` | corroborated | online_vehicles |
| `IS_VEHICLE_DRIVEABLE` | `0xF09D8C864792D64E` | bool | block128 vehicle, bits32 fireCheck, bits32 waterCheck | `0x7193030` | `0x70AEA70` | verified-medium | vehicle_paint |
| `IS_VEHICLE_ON_ALL_WHEELS` | `0xD69AB11FF2A2EE6A` | bool | Vehicle vehicleCandidate | `0x719FF40` | `0x70BBA30` | corroborated | vehicles |
| `IS_VEHICLE_READY_FOR_USE` | `0x2A7DC0588CE58015` | bool | Vehicle veh | `0x71AFF10` | `0x70CBAF0` | exe-ghidra-consensus-3 | vehicle_spawn |
| `IS_VEHICLE_SEAT_FREE` | `0x355B131B1FAD3E4E` | bool | Vehicle vehicleCandidate, int32 arg1 | `0x7197C60` | `0x70B36F0` | corroborated | missions, online_players, online_session, online_vehicles, peds, weapons |
| `IS_VEHICLE_SIREN_ON` | `0x2BD8340A7E0612F6` | bool | Vehicle vehicleCandidate | `0x7196910` | `0x70B2380` | exe-behaviour+list | online_session, vehicles |
| `IS_VEHICLE_TYRE_BURST` | `0x0522993D57192214` | bool | Vehicle vehicleCandidate, byte arg1, bits32 arg2 | `0x719A060` | `0x70B5B00` | model-verified | online_vehicles, vehicles |
| `IS_VEHICLE_WINDOW_INTACT` | `0xC1FA4ED3F186EF59` | bool | Vehicle vehicleCandidate, bits32 arg1 | `0x71A3280` | `0x70BEF50` | corroborated | online_vehicles |
| `LOWER_CONVERTIBLE_ROOF` | `0x2B04D92D74EB602D` | void | Entity entityCandidate, bits32 instantlyLower | `0x71A0520` | `0x70BC010` | exe-ghidra-official | online_session, online_vehicles |
| `MODIFY_VEHICLE_TOP_SPEED` | `0x8B353295CA526C73` | void | Entity entityCandidate, float32 arg1 | `0x71A3360` | `0x70BF030` | corroborated | vehicles |
| `PLAY_VEHICLE_HORN_FOR_DURATION` | `0x73018455AC002583` | void | Entity entityCandidate, bits32 arg1 | `0x71A9480` | `0x70C5020` | iter1-high | online_session, spooner |
| `RAISE_CONVERTIBLE_ROOF` | `0x7B979FB614C5499E` | void | Entity entityCandidate, bits32 instantlyRaise | `0x71A06C0` | `0x70BC1B0` | exe-ghidra-official | online_session, online_vehicles |
| `REMOVE_MOD_ITEM_FROM_VEHICLE` (or `REMOVE_VEHICLE_RECIPE`) | `0xBAF45734DD937C4E` | void | Vehicle veh, bits32 modItem | `0x71A0790` | `0x70BC280` | exe-ghidra-adjudicated | natives, online_vehicles, rewind, vehicle_paint, vehicle_spawn, vehicles |
| `REMOVE_VEHICLE_WINDOW` | `0xEA0D220E8BA0EA5D` | void | Entity entityCandidate, bits32 arg1 | `0x719D9A0` | `0x70B9410` | corroborated | online_vehicles |
| `RESET_ALL_VEHICLE_DIRT` | `0x64F3F1110638A77E` | void | Entity entityCandidate | `0x7191510` | `0x70ACE10` | exe-behaviour-medium | peds, vehicles |
| `RESET_VEHICLE_NUMBER_PLATE_TEXT` | `0x627BE048D91DF1C7` | void | Entity entityCandidate | `0x71B5E10` | `0x70D19F0` | estimate low | online_session, peds, vehicles |
| `SET_DISABLE_VEHICLE_ENGINE_FIRES` | `0xD4F946A12EB911A0` | void | Entity entityCandidate, bits32 arg1 | `0x7199180` | `0x70B4C20` | corroborated | online_vehicles |
| `SET_DISABLE_VEHICLE_PETROL_TANK_FIRES` | `0xE64FB50048F67954` | void | Entity entityCandidate, bits32 arg1 | `0x71A48B0` | `0x70C0580` | corroborated | online_vehicles |
| `SET_MUD_LEVEL_FOR_VEHICLE` (or `_SET_VEHICLE_MUD_LEVEL`) | `0x9B34CD75B2EA1B68` | void | Entity entityCandidate, float32 level | `0x7194F10` | `0x70B0970` | exe-ghidra-medium | spooner |
| `SET_PETROL_LEVEL_FRACTION` | `0x27AF2B2CB362AC7B` | void | Vehicle veh, float32 fraction | `0x719A840` | `0x70B6370` | exe-ghidra-medium | online_session, rewind, vehicles |
| `SET_VEHICLE_ALARM_TIME` (or `SET_VEHICLE_ACTIVE_FOR_PED_NAVIGATION`) | `0x10F7701F2CDFDC59` | void | Vehicle vehicleCandidate, uint32 arg1 | `0x71A9EC0` | `0x70C5A60` | exe-behaviour-medium | spooner, vehicles |
| `SET_VEHICLE_ALL_LIGHTS_ON` (or `SET_VEHICLE_ALLOW_HOMING_MISSLE_LOCKON_SYNCED`) | `0x330984446DA4D737` | void | Vehicle vehicleCandidate, bool32 toggle | `0x71B8B40` | `0x70D4920` | exe-ghidra-consensus | spooner |
| `SET_VEHICLE_BODY_HEALTH` | `0x0D73985FAA33551B` | void | block128 arg0, float32 arg1 | `0x71A1450` | `0x70BCF40` | corroborated | online_vehicles, vehicles |
| `SET_VEHICLE_BURNOUT` | `0x7DC679BC88D6D0F1` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71985C0` | `0x70B4050` | model-verified-medium | online_session, online_vehicles |
| `SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED` | `0x17EEABE3B407ECE5` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71BA9A0` | `0x70D6890` | corroborated | spooner, vehicles |
| `SET_VEHICLE_CAN_BREAK` | `0x4B9B99EE3A1262A6` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x719A970` | `0x70B64A0` | corroborated | vehicles |
| `SET_VEHICLE_DEFORMATION_SCALE` | `0x900563B76B45FEF7` | void | block128 arg0, float32 scale | `0x71C72D0` | `0x70E3A80` | exe-ghidra-medium | vehicles |
| `SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME` | `0x03D84ECC9F9C8B14` | void | float32 arg0 | `0x71C3B10` | `0x70DFC10` | corroborated | online_session, weather |
| `SET_VEHICLE_DIRT_LEVEL` | `0x116EA2F58A73CB9F` | void | Vehicle vehicleCandidate, float32 arg1 | `0x719E2B0` | `0x70B9DB0` | corroborated | online_session, rewind, vehicle_spawn, vehicles |
| `SET_VEHICLE_DOORS_LOCKED` | `0xF8A2AA2669087595` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71A3C20` | `0x70BF8F0` | corroborated | spooner, vehicle_spawn, vehicles, weapons |
| `SET_VEHICLE_DOORS_LOCKED_FOR_PED` | `0x88EA2F09E464074E` | void | unknown arg0, unknown arg1, unknown arg2 | `0x71B7270` | `0x70D2E50` | exe-behaviour-medium | spooner |
| `SET_VEHICLE_DOORS_SHUT` | `0xA4EE0DA55B00329B` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x719E3B0` | `0x70B9EB0` | corroborated | vehicles |
| `SET_VEHICLE_DOOR_BROKEN` | `0x5E39287F699930DF` | void | Vehicle vehicleCandidate, bits32 arg1, bits32 arg2 | `0x71A1600` | `0x70BD0F0` | corroborated | online_vehicles |
| `SET_VEHICLE_DOOR_CONTROL` | `0x457EB1302A80EF14` | void | Vehicle vehicleCandidate, bits32 arg1, bits32 arg2, float32 arg3 | `0x71A3920` | `0x70BF5F0` | corroborated | online_session, rewind |
| `SET_VEHICLE_DOOR_OPEN` | `0x5B98DBEDAAF31C6D` | void | Vehicle vehicle, bits32 doorIndex, bits32 arg2, bits32 arg3 | `0x719AA50` | `0x70B6580` | verified-medium | online_session, online_vehicles, vehicles |
| `SET_VEHICLE_DOOR_SHUT` | `0xE02F15F695C3DB46` | void | Vehicle vehicle, bits32 doorIndex, bits32 arg2 | `0x719AB30` | `0x70B6660` | verified-medium | online_session, online_vehicles, rewind |
| `SET_VEHICLE_ENGINE_HEALTH` | `0x74B9AB107423A466` | void | block128 arg0, float32 arg1 | `0x71A6780` | `0x70C2450` | corroborated | online_vehicles, peds, vehicles, weather |
| `SET_VEHICLE_ENGINE_ON` | `0x3465D18749B305EB` | void | Vehicle veh, bits32 on, bits32 instantly, bits32 disableAutoStart | `0x719ABF0` | `0x70B6720` | corroborated | menu_options, online_session, online_vehicles, peds, rewind, spooner, vehicles, weather |
| `SET_VEHICLE_EXCLUSIVE_DRIVER` | `0xC46B9C49394640ED` | void | unknown arg0, unknown arg1, unknown arg2 | `0x71B0790` | `0x70CC370` | corroborated | online_players |
| `SET_VEHICLE_FIXED` | `0x562E51A9867EED7D` | void | Vehicle veh | `0x7195430` | `0x70B0E90` | corroborated | menu_options, online_vehicles, rewind, vehicles, weapons |
| `SET_VEHICLE_FORWARD_SPEED` | `0x60ED09180606D50B` | void | Vehicle vehicleCandidate, float32 arg1, bits32 arg2 | `0x71A6830` | `0x70C2500` | corroborated | bodyguards, menu_options, peds, vehicles, weapons |
| `SET_VEHICLE_FULLBEAM` | `0x9408EC238C9C66B2` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x719ACE0` | `0x70B6810` | model-verified | online_session, online_vehicles |
| `SET_VEHICLE_GRAVITY` | `0x588ADBCC60B33179` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71986A0` | `0x70B4130` | model-verified-medium | natives, spooner, vehicles |
| `SET_VEHICLE_HANDBRAKE` | `0x3B1668EF6E41AE51` | void | block128 arg0, bool32 arg1 | `0x719E510` | `0x70BA010` | corroborated | menu_options, online_vehicles, weather |
| `SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER` | `0x12C6863A44A5C057` | void | block128 arg0, bool32 arg1 | `0x71BD0E0` | `0x70D9080` | corroborated | vehicles |
| `SET_VEHICLE_HAS_MUTED_SIRENS` | `0xA8F21F3C1960BF50` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71ADE20` | `0x70C9910` | inferred-high | online_session, spooner |
| `SET_VEHICLE_HAS_UNBREAKABLE_LIGHTS` | `0xFD75FA0D36FC7AA1` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71BD140` | `0x70D90E0` | corroborated | vehicles |
| `SET_VEHICLE_HEADLIGHT_SHADOWS` | `0x88638E3B8C6873BA` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71A69B0` | `0x70C2560` | model-verified-medium | spooner |
| `SET_VEHICLE_INDICATOR_LIGHTS` | `0x1561A233A564614A` | void | Vehicle vehicle, bits32 turnSignal, bool32 toggle | `0x71B07F0` | `0x70CC3D0` | verified-medium | online_session, online_vehicles, spooner |
| `SET_VEHICLE_INDIVIDUAL_DOORS_LOCKED` | `0x6A33BF09560E28AE` | void | Vehicle vehicleCandidate, bits32 arg1, bits32 arg2 | `0x71BEA50` | `0x70DA9F0` | corroborated | online_vehicles |
| `SET_VEHICLE_IS_CONSIDERED_BY_PLAYER` | `0x93A7DA1AAB7FF2C7` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71BD200` | `0x70D91A0` | corroborated | spooner, vehicles |
| `SET_VEHICLE_IS_STOLEN` | `0x200DA36593CD037E` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x719AE40` | `0x70B6970` | corroborated | vehicles |
| `SET_VEHICLE_KEEP_ENGINE_ON_WHEN_ABANDONED` | `0x17C5DC7CEAB64580` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71C2E80` | `0x70DEF80` | corroborated | spooner |
| `SET_VEHICLE_LIGHTS` | `0x6AD351829D60F5F1` | void | Vehicle vehicleCandidate, uint32 arg1 | `0x7196BA0` | `0x70B2610` | corroborated | online_session, peds |
| `SET_VEHICLE_NEEDS_KEYS` | `0xE0EF4FFB6A7C23C7` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71C2F80` | `0x70DF080` | estimate low | vehicle_spawn, vehicles |
| `SET_VEHICLE_NEVER_UNLOCKS` | `0xEF7185CF3B34C7C6` | void | block128 arg0, bool32 arg1 | `0x71B7530` | `0x70D33D0` | estimate low | vehicle_spawn |
| `SET_VEHICLE_ON_GROUND_PROPERLY` | `0xFE1F80AD8D9CCCDA` | byte | block128 arg0, bool32 arg1, bits32 arg2, bool32 arg3 | `0x71B2690` | `0x70CE300` | corroborated | bodyguards, peds, teleport, vehicles |
| `SET_VEHICLE_PETROL_TANK_HEALTH` | `0x1C4136B3954D6E71` | void | block128 arg0, float32 arg1 | `0x71B2700` | `0x70CE370` | corroborated | vehicles |
| `SET_VEHICLE_SPECIAL_LIGHTS` | `0x1B9107B9A2DDFF65` | void | Vehicle vehicleCandidate, bool32 toggle | `0x71954E0` | `0x70B0F40` | exe-ghidra-consensus | online_session, online_vehicles, rewind, spooner |
| `SET_VEHICLE_STRONG` | `0x36077FC254CEAAEA` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x7196F10` | `0x70B2980` | corroborated | spooner, vehicles |
| `SET_VEHICLE_TYRES_CAN_BURST` | `0xCAEF901A142F5B16` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71AA5B0` | `0x70C6250` | corroborated | spooner, vehicles |
| `SET_VEHICLE_TYRE_BURST` | `0x7EBEF0D1E7E88C8D` | void | Vehicle vehicleCandidate, byte arg1, bits32 arg2, float32 arg3 | `0x719E800` | `0x70BA300` | layout+scripthook-vi | online_vehicles, peds |
| `SET_VEHICLE_TYRE_FIXED` | `0xE96DF8FD94B93678` | void | Vehicle vehicleCandidate, byte arg1 | `0x719EA20` | `0x70BA520` | model-verified | vehicles |
| `SET_VEHICLE_UNDRIVEABLE` | `0x8EC5D56B9177B454` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71A3FA0` | `0x70BFC70` | corroborated | peds, vehicles |
| `SET_VEHICLE_WHEELS_CAN_BREAK` | `0xFD8A04887C6EC83B` | void | Vehicle vehicleCandidate, bits32 arg1 | `0x71AE260` | `0x70C9DB0` | corroborated | vehicles |
| `START_VEHICLE_ALARM` | `0x8CE5AE8F25EDCFF7` | void | Entity entityCandidate | `0x7198850` | `0x70B42E0` | model-verified-medium | online_session, peds, spooner, vehicles |
| `STOP_BRINGING_VEHICLE_TO_HALT` | `0x0225E7D183F9CCF4` | void | block128 arg0 | `0x71B0A30` | `0x70CC610` | corroborated | online_vehicles |
| `STOP_VEHICLE_HORN` | `0xF11E7CCD193A47CC` | void | Entity entityCandidate | `0x71955C0` | `0x70B1020` | exe-behaviour | online_session, online_vehicles, spooner |

## WATER

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `GET_WATER_HEIGHT` | `0xD77EC09603574DC0` | bool | block128 arg0, pointer arg1 | `0x71731E0` | `0x708EF40` | corroborated | missions |
| `TEST_VERTICAL_PROBE_AGAINST_ALL_WATER` | `0xE1CEBD1DD4CBAE05` | bits64 | block128 arg0, bits32 arg1, bits32* arg2 | `0x71739E0` | `0x708F880` | corroborated | game_objects, peds |

## WEAPON

| Name | Hash | Returns | Parameters | 01.002.001 | 01.003.001 | Certainty | Used in |
|---|---|---|---|---|---|---|---|
| `ADD_WEAPON_OBJECT_COMPONENTS` | `0x7EB4D8252084C7E1` | bool | block128 weaponObject, pointer components | `0x718B3A0` | `0x70A6D80` | exe-ghidra-medium | online_look |
| `DISABLE_WEAPON_SELECTION_FOR_PED` | `0x91C88489A4B3C205` | void | block128 arg0, bool32 instant, bits32 arg2 | `0x71902F0` | `0x70ABEB0` | exe-ghidra-medium | weapons |
| `ENABLE_WEAPON_SELECTION_FOR_PED` | `0xF3EC1BE581569450` | void | block128 arg0, bool32 arg1 | `0x7190110` | `0x70ABCD0` | exe-ghidra-medium | weapons |
| `GET_AMMO_COUNT_FOR_PED_WEAPON_GUID` (or `_GET_AMMO_IN_PED_WEAPON_FROM_GUID`) | `0xDE0AE69BB7DC0EC5` | bits64 | Entity entityCandidate, pointer arg1 | `0x718CFF0` | `0x70A8A10` | exe-behaviour-medium | natives |
| `GET_AMMO_IN_CLIP_BY_INVENTORY_UID` | `0x767F0AE99870FF7A` | bool | Entity entityCandidate, bits32* arg1, pointer arg2 | `0x717D1F0` | `0x7098DF0` | exe-behaviour+list | natives |
| `GET_BEST_PED_WEAPON` | `0x7477751D7B7C1671` | int32 | Entity entityCandidate, bool32 arg1, bool32 arg2 | `0x7179E20` | `0x70959D0` | corroborated | weapons |
| `GET_CURRENT_PED_WEAPON` | `0x465FE2ABC5781BB4` | bool | Ped ped, bits32* weaponHash, int32 slot, bits32 arg3 | `0x717D7E0` | `0x70993E0` | verified-medium | natives |
| `GET_CURRENT_PED_WEAPON_ENTITY_INDEX` | `0x650F4A03C4C6F56C` | block128 | Entity entityCandidate, int32 arg1 | `0x718D560` | `0x70A8FA0` | corroborated | online_players, weapons |
| `GET_MAX_AMMO` | `0x85DF36CC23E9EDD3` | bool | Entity entityCandidate, bits32* arg1, bits32 arg2 | `0x7177200` | `0x7092D90` | corroborated | inventory |
| `GET_PED_AMMO_BY_TYPE` | `0xAA86B93EC62DDFCE` | int32 | block128 arg0, bits32 arg1 | `0x7179F50` | `0x7095B70` | corroborated | natives |
| `GET_PED_AMMO_TYPE_FROM_WEAPON` | `0xCD94608B80152C74` | bits64 | Ped pedCandidate, bits32 arg1 | `0x7186020` | `0x70A19F0` | corroborated | inventory, rewind |
| `GET_PED_WEAPON_GUID_AT_ATTACH_POINT` | `0xA71ADD9A96D61DDE` | bool | Ped pedCandidate, bits32* arg1, bits32 arg2, bits32 arg3 | `0x718CA90` | `0x70A84B0` | corroborated | natives, rewind, weapons |
| `GET_SELECTED_PED_WEAPON` (or `_GET_PED_CURRENT_HELD_WEAPON`) | `0xA8FED2547BDA3A0F` | bits64 | Entity entityCandidate | `0x717F860` | `0x709B460` | exe-behaviour+list-medium | weapons |
| `HAS_PED_GOT_WEAPON` | `0x770BD74372134FD0` | bool | unknown arg0, unknown arg1, unknown arg2, unknown arg3 | `0x71791B0` | `0x7094D60` | corroborated | natives, online_combat, peds |
| `HIDE_PED_EQUIPPED_WEAPONS` (or `_HIDE_PED_WEAPONS`) | `0x21C39C1303337791` | void | unknown arg0, unknown arg1, unknown immediately | `0x7177E70` | `0x7093A00` | exe-ghidra-medium | online_players, rewind, weapons |
| `IS_FLASHLIGHT_ON_WEAPON_OBJECT` | `0x0EDAF24C4F42011D` | bool | Entity entityCandidate | `0x7181960` | `0x709D570` | exe-behaviour-medium | game_objects |
| `IS_PED_WEAPON_READY_TO_SHOOT` | `0x0D0D98B647F35D6B` | bool | Ped pedCandidate | `0x7184620` | `0x709FFE0` | corroborated | movement |
| `IS_WEAPON_SELECTION_DISABLED_FOR_PED` | `0x1DCC2C16FEAFF6BF` | bool | Entity entityCandidate, bits32 arg1 | `0x7190EF0` | `0x70AC7F0` | exe-behaviour-medium | weapons |
| `REFILL_AMMO_IN_CURRENT_PED_WEAPON` | `0x543FAA0BF5D54848` | bits64 | Entity entityCandidate | `0x717EB00` | `0x709A700` | listing-guess | online_players, online_session |
| `REMOVE_ALL_PED_WEAPONS_OF_CATEGORY` | `0xB6BD7F776A5B4AEC` | void | bits64 arg0, bits64 category, bits32 removeReason | `0x718C220` | `0x70A7C20` | exe-ghidra-medium | peds |
| `REMOVE_WEAPON_FROM_PED_BY_GUID` | `0x6E7EEB7AAE3C48EA` | int32 | Entity entityCandidate, pointer arg1, bits32 arg2 | `0x7188CA0` | `0x70A4670` | iter1-high | inventory |
| `REMOVE_WEAPON_OBJECT_COMPONENTS` | `0x6F96CA1470CDD36D` | bool | block128 arg0, pointer arg1 | `0x718F180` | `0x70AABC0` | exe-behaviour-medium | online_look |
| `SET_ALLOW_ANY_WEAPON_DROP` | `0x9827464987FCF387` | void | Entity entityCandidate, bits32 arg1 | `0x7181B10` | `0x709D730` | corroborated | online_combat, peds, weapons |
| `SET_ALLOW_WEAPON_FOR_PED` | `0x230E8BDB5C8E9588` | void | Entity entityCandidate, bits32 weaponHash, bits32 allow | `0x7187120` | `0x70A2AF0` | exe-ghidra-consensus | weapons |
| `SET_AMMO_IN_CLIP` | `0x29A34B68232D56CB` | byte | Entity entityCandidate, bits64 arg1, bits32 arg2 | `0x7177B00` | `0x7093690` | corroborated | natives, weapons |
| `SET_CURRENT_PED_WEAPON` | `0xAB6883F352096D4D` | void | Ped ped, bits32 weaponHash, bits32 equipNow, bits32 arg3, bits32 arg4, bits32 arg5, bits32 arg6 | `0x717EBC0` | `0x709A7C0` | verified-medium | online_combat, peds, rewind, sky, weapons |
| `SET_FLASHLIGHT_ON_WEAPON_OBJECT` | `0xF293FF178DF6CD4B` | void | Entity weaponObject, bits32 toggle | `0x71836C0` | `0x709F060` | exe-ghidra | online_look |
| `SET_PED_AMMO_BY_TYPE` | `0xEE189281A02E1E0F` | void | Ped pedCandidate, uint32 arg1, int32 arg2, bits32 arg3 | `0x717A720` | `0x7096340` | corroborated | inventory, rewind, weapons |
| `SET_PED_CURRENT_WEAPON_VISIBLE` | `0x0212658FF8DA5B33` | void | Ped pedCandidate, bits32 arg1, bits32 arg2, bits32 arg3 | `0x718AA10` | `0x70A63F0` | corroborated | weapons |
| `SET_PED_WEAPON_ATTACH_POINT_VISIBILITY` | `0xA3F368F3981DE533` | void | Ped pedCandidate, bits32 arg1, bits32 arg2 | `0x718D9F0` | `0x70A9430` | listing-guess | online_look, weapons |

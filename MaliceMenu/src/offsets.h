#ifndef MALICE_OFFSETS_H
#define MALICE_OFFSETS_H

/*
 * Game addresses used by the menu, merged from the former per-module
 * src/offsets/<Module>.h headers.  Each game address appears exactly once,
 * under the most descriptive evidence-backed name.  Direct native handlers
 * keep their GTA VI native-database identity from natives.h and are aliased
 * here under the name the calling subsystem uses.
 *
 * Game addresses are GTA VI PPSA01547 01.003.001 **eboot vaddrs**, each
 * written as MALICE_GAME_BASE + vaddr because firmware 14.23 randomises the
 * image base on every launch (see natives.h).  The old build stored them
 * pre-biased by 0x400000, which only worked while the image sat at a fixed
 * 0x400000.  The UI_* values are this menu's own fixed state page inside the
 * game process and are not affected by ASLR.
 */

#include <stdint.h>

#include "natives.h"

/* ---- entity, ped and vehicle access ------------------------------- */

#define GAME_WARDROBE_ITEM_LOOKUP (MALICE_GAME_BASE + UINT64_C(0x03c6a30)) /* definition in GAME_WARDROBE_REGISTRY */
#define GAME_VEHICLE_DATA_LOOKUP (MALICE_GAME_BASE + UINT64_C(0x060ff90))  /* vehicle handle -> data object */
#define GAME_ENTITY_FROM_HANDLE (MALICE_GAME_BASE + UINT64_C(0x05c6ca0))   /* Entity handle -> entity object */
#define GAME_HANDLE_FROM_ENTITY (MALICE_GAME_BASE + UINT64_C(0x0740400))   /* entity object -> Entity handle */
#define GAME_ENTITY_DELETE (MALICE_GAME_BASE + UINT64_C(0x2707b70))
#define GAME_VEHICLE_SEATS (MALICE_GAME_BASE + UINT64_C(0x0001320))  /* seat occupancy array for a vehicle handle */
#define GAME_VEHICLE_LAYOUT (MALICE_GAME_BASE + UINT64_C(0x0010570)) /* vehicle info/layout for a vehicle handle */
#define GAME_PED_CREATE (MALICE_GAME_BASE + UINT64_C(0x5289fe0))    /* run the 0x400-byte ped creation block */
#define GAME_REQUEST_VALID (MALICE_GAME_BASE + UINT64_C(0x5b2eb20)) /* validate an appearance request slot */
#define GAME_VEHICLE_CREATE_REQUEST (MALICE_GAME_BASE + UINT64_C(0x6cf8d50))

/* ---- vehicle item registries -------------------------------------- */

#define GAME_PAD_CALLBACK_SLOT (MALICE_GAME_BASE + UINT64_C(0x0a346878)) /* GOT slot of imported pad fn, NID "YndgXqQVV7c#U#U" (PLT index 235; it was 234 in 01.002.001) */ /* game input callback slot */
#define GAME_VEHICLE_PAINT_REF_B (MALICE_GAME_BASE + UINT64_C(0xa0704e8))
#define GAME_VEHICLE_PAINT_REF_A (MALICE_GAME_BASE + UINT64_C(0xa070568))
#define GAME_VEHICLE_ITEM_VTABLE (MALICE_GAME_BASE + UINT64_C(0xa071e60))
#define GAME_VEHICLE_PAINT_VTABLE (MALICE_GAME_BASE + UINT64_C(0xa071f10))
#define GAME_VEHICLE_COMPONENT_VTABLE (MALICE_GAME_BASE + UINT64_C(0xa072660))
#define GAME_VEHICLE_PRESET_VTABLE (MALICE_GAME_BASE + UINT64_C(0xa072ad0))

/* ---- HUD, blips and notification objects -------------------------- */

#define GAME_HUD_READY (MALICE_GAME_BASE + UINT64_C(0xaf02ec0))
#define GAME_WAYPOINT_BLIP (MALICE_GAME_BASE + UINT64_C(0xaeec338)) /* current waypoint blip entry */
#define GAME_OBJECTIVE_HANDLE (MALICE_GAME_BASE + UINT64_C(0xaeecad0))
#define GAME_HUD_OBJECT (MALICE_GAME_BASE + UINT64_C(0xaf0b868))
#define GAME_ENTITY_STATES (MALICE_GAME_BASE + UINT64_C(0xb051998))    /* per-ped state bytes */
#define GAME_APPEARANCE_SLOTS (MALICE_GAME_BASE + UINT64_C(0xb061e20)) /* 0x80-byte appearance request slots */
#define GAME_APPEARANCE_COUNT (MALICE_GAME_BASE + UINT64_C(0xb061e6c))
#define GAME_APPEARANCE_ITEMS (MALICE_GAME_BASE + UINT64_C(0xb061e70))
#define GAME_OUTFIT_TABLE (MALICE_GAME_BASE + UINT64_C(0xb067fe0)) /* hash table of ready outfits */

#define GAME_SOUND_BANK UINT64_C(0x0c39b8368)
#define GAME_WATER_GRID (MALICE_GAME_BASE + UINT64_C(0xc0ac368))
#define GAME_OBJECTIVE_MANAGER (MALICE_GAME_BASE + UINT64_C(0xc283680))
#define GAME_DRAW_BUFFER_0 (MALICE_GAME_BASE + UINT64_C(0xc2a6a40))
#define GAME_DRAW_COUNT_0 (MALICE_GAME_BASE + UINT64_C(0xc2ae740))
#define GAME_DRAW_BUFFER_1 (MALICE_GAME_BASE + UINT64_C(0xc2ae748))
#define GAME_DRAW_COUNT_1 (MALICE_GAME_BASE + UINT64_C(0xc2b6448))
#define GAME_ESP_ANCHOR_BUFFER (MALICE_GAME_BASE + UINT64_C(0xc2b6450))
#define GAME_ESP_ANCHOR_COUNT (MALICE_GAME_BASE + UINT64_C(0xc2b6850))

/* ---- vehicle, paint and wardrobe registries ----------------------- */

#define GAME_VEHICLE_COMPONENT_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xcb808c8))
#define GAME_VEHICLE_PAINT_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xcb808d0))
#define GAME_VEHICLE_ITEM_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xcb80940))
/* Toast descriptor objects stored into the notification argument struct.
   These were inline literals in hooks.c (0xa4fb3d0 / 0xa4e36d0, old biased
   runtime values) and so were missed by the define-only porting pass.
   STYLE_A is certain: same vtable slot layout, and +0x30 holds the default
   stub (old 0x11550 -> new 0x106c0).  STYLE_B is high confidence: its three
   leading slots match with the 0xb0 internal delta preserved (7/8 xref
   votes), but its tail layout changed between builds. */
#define GAME_TOAST_STYLE_A (MALICE_GAME_BASE + UINT64_C(0xa056db0))
#define GAME_TOAST_STYLE_B (MALICE_GAME_BASE + UINT64_C(0xa056e80))
#define GAME_SOUND_MANAGER (MALICE_GAME_BASE + UINT64_C(0xcc464e0))

/* ---- weather, water and clock ------------------------------------- */

#define GAME_WEATHER_COUNT (MALICE_GAME_BASE + UINT64_C(0xd6b2440))
#define GAME_WEATHER_CLOUD_TABLE (MALICE_GAME_BASE + UINT64_C(0xd6b2458))
#define GAME_WEATHER_ROWS (MALICE_GAME_BASE + UINT64_C(0xd6b2478))
#define GAME_WEATHER_SLOT_CURRENT (MALICE_GAME_BASE + UINT64_C(0xd6b2750))
#define GAME_WEATHER_SLOT_NEXT (MALICE_GAME_BASE + UINT64_C(0xd6b2754))
#define GAME_WEATHER_SLOT_EXTRA (MALICE_GAME_BASE + UINT64_C(0xd6b278c))
#define GAME_WEATHER_PARAM_INDEX (MALICE_GAME_BASE + UINT64_C(0xd6b2bd8))
#define GAME_WEATHER_PARAM_COUNT (MALICE_GAME_BASE + UINT64_C(0xd6b2be0))

#define GAME_VEHICLE_POOL (MALICE_GAME_BASE + UINT64_C(0xd742fc0)) /* shared vehicle entity pool */
#define GAME_FLOOD_HEIGHT (MALICE_GAME_BASE + UINT64_C(0xdba79b4))
#define GAME_CAMERA_FRAME_BASE (MALICE_GAME_BASE + UINT64_C(0xdbe4600)) /* two 0x730-byte camera frames */
#define GAME_LOCAL_PED_POINTER (MALICE_GAME_BASE + UINT64_C(0xdbf8000))
#define GAME_CLOCK_HOUR (MALICE_GAME_BASE + UINT64_C(0xdc08a30))
#define GAME_CLOCK_MINUTE (MALICE_GAME_BASE + UINT64_C(0xdc08a34))
#define GAME_CLOCK_SECOND (MALICE_GAME_BASE + UINT64_C(0xdc08a38))
#define GAME_VEHICLE_PRESET_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xdc09128))
#define GAME_VEHICLE_LABEL_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xdc09f40))
#define GAME_PED_POOL (MALICE_GAME_BASE + UINT64_C(0xdc092b0))
#define GAME_WARDROBE_REGISTRY (MALICE_GAME_BASE + UINT64_C(0xe47c1c8))
#define GAME_WARDROBE_RECORDS (MALICE_GAME_BASE + UINT64_C(0xe47c1d8))
#define GAME_WARDROBE_BUCKET_COUNT (MALICE_GAME_BASE + UINT64_C(0xe47c1e0))
#define GAME_WARDROBE_BUCKETS (MALICE_GAME_BASE + UINT64_C(0xe47c1e8))
#define GAME_WARDROBE_CATEGORY_RECORDS (MALICE_GAME_BASE + UINT64_C(0xe47c2f8))
#define GAME_WARDROBE_CATEGORY_COUNT (MALICE_GAME_BASE + UINT64_C(0xe47c300))
#define GAME_MODEL_REGISTRY_COUNT (MALICE_GAME_BASE + UINT64_C(0xe47df04))
#define GAME_MODEL_REGISTRY_BUCKETS (MALICE_GAME_BASE + UINT64_C(0xe47df08))
#define GAME_RESOURCE_BASE (MALICE_GAME_BASE + UINT64_C(0xe59a1c0))
#define GAME_FRAME_BUFFER_INDEX (MALICE_GAME_BASE + UINT64_C(0xe5d36e8)) /* 0/1 double-buffer selector */
#define GAME_BLIP_POOL (MALICE_GAME_BASE + UINT64_C(0xe685b98))
#define GAME_TXD_POOL_DATA (MALICE_GAME_BASE + UINT64_C(0xe6aeb08))
#define GAME_TXD_POOL_STRIDE (MALICE_GAME_BASE + UINT64_C(0xe6aeb10))
#define GAME_TXD_POOL_COUNT (MALICE_GAME_BASE + UINT64_C(0xe6aeb14))
#define GAME_TXD_POOL_OCCUPIED (MALICE_GAME_BASE + UINT64_C(0xe6aeb28))
#define GAME_TXD_POOL_ENTRIES (MALICE_GAME_BASE + UINT64_C(0xe6aeb48))
#define GAME_HUMAN_MODEL_TYPE UINT64_C(0xf6a70676)

/* ---- game functions (non-native) ---------------------------------- */

/* Scaleform movie interface: resolve-and-set member, resolve-and-get
 * member, create an ActionScript object, invoke a method, find a child. */
#define GAME_UI_GET_MEMBER (MALICE_GAME_BASE + UINT64_C(0x0335fd0))
#define GAME_UI_SET_MEMBER (MALICE_GAME_BASE + UINT64_C(0x1e6a0c0))
#define GAME_UI_CREATE_OBJECT (MALICE_GAME_BASE + UINT64_C(0x1e7b2b0))
#define GAME_UI_INVOKE_METHOD (MALICE_GAME_BASE + UINT64_C(0x239d040))
#define GAME_UI_FIND_OBJECT (MALICE_GAME_BASE + UINT64_C(0x8d43eb0))

#define GAME_PED_REQUEST_RELEASE (MALICE_GAME_BASE + UINT64_C(0x1772d40))
#define GAME_APPEARANCE_START (MALICE_GAME_BASE + UINT64_C(0x1e9ac40))
#define GAME_PLAY_SOUND (MALICE_GAME_BASE + UINT64_C(0x155ab90)) /* (manager, hash, bank, 0, 0, volume) */
#define GAME_PED_INIT (MALICE_GAME_BASE + UINT64_C(0x089e4f0))
#define GAME_APPEARANCE_CREATE (MALICE_GAME_BASE + UINT64_C(0x3042620))
#define GAME_APPEARANCE_RELEASE (MALICE_GAME_BASE + UINT64_C(0x2c3cbc0))
#define GAME_OBJECTIVE_TEXT (MALICE_GAME_BASE + UINT64_C(0x28be120))
#define GAME_LABEL_LOOKUP (MALICE_GAME_BASE + UINT64_C(0x3835410)) /* (0xffffffff00000000, hash) -> UTF-8 */
#define GAME_CENTRAL_MESSAGE (MALICE_GAME_BASE + UINT64_C(0x51f0c70))
#define GAME_NOTIFICATION_BANNER (MALICE_GAME_BASE + UINT64_C(0x51f0ec0))
#define GAME_HELP_TEXT (MALICE_GAME_BASE + UINT64_C(0x51f1050))
#define GAME_TIMED_HELP (MALICE_GAME_BASE + UINT64_C(0x51f1490))
#define GAME_TICKER_TEXT (MALICE_GAME_BASE + UINT64_C(0x51f1b90))
#define GAME_TOAST (MALICE_GAME_BASE + UINT64_C(0x51f1bd0))
#define GAME_VEHICLE_NODE (MALICE_GAME_BASE + UINT64_C(0x6bf7c70))
#define GAME_GROUND_PROBE (MALICE_GAME_BASE + UINT64_C(0x6c8f880))

/* Native handlers aliased to their use in the menu. */
#define GAME_SCENE_READY NATIVE_0x2BA240376BEA9F2D
#define GAME_SCENE_START NATIVE_0xA3B96F8F322C9361
#define GAME_SCENE_LOAD NATIVE_0x4097FE9742C2CC15
#define GAME_SCENE_STOP NATIVE_0x1B6C104179335083
#define GAME_ENTITY_SET_POSITION NATIVE_0xA3DF0FC3F6E71CA9
#define GAME_VEHICLE_RESET_MOTION NATIVE_0xFE1F80AD8D9CCCDA
#define GAME_COLLISION_READY NATIVE_0xEC63BA54940423B9
#define GAME_REQUEST_STREAMING NATIVE_0xAF2E76B07C5728E9
#define GAME_BLIP_SPRITE_DRAW NATIVE_0x9F47B86CD5A28148

/* ---- menu UI control page (this menu's own state) ----------------- */

#define UI_EXT_POINTER_ADDRESS UINT64_C(0x9200000800)     /* -> 64 KiB scratch allocation */
#define UI_EXTERNAL_STATUS_ADDRESS UINT64_C(0x9200000810) /* pad hook status words */
#define UI_CONTROL_BASE UINT64_C(0x9200001000)
#define UI_GENERATION_ADDRESS UINT64_C(0x9200001008)
#define UI_ROOT_ADDRESS UINT64_C(0x9200001038)
#define UI_SCRATCH_ADDRESS UINT64_C(0x92000010a8)
#define UI_ANIM_TEXT_ADDRESS UINT64_C(0x9200001128) /* footer text object */
#define UI_TEXT_FIELDS_ADDRESS UINT64_C(0x9200001168)
#define UI_SLIDER_HIGHLIGHT_ADDRESS UINT64_C(0x92000014c8)
#define UI_SELECTED_ADDRESS UINT64_C(0x92000014f8)
#define UI_POSITION_TEXT_ADDRESS UINT64_C(0x9200001590)
#define UI_VALUE_FIELDS_ADDRESS UINT64_C(0x9200001620)
#define UI_SLIDER_BACKGROUND_ADDRESS UINT64_C(0x9200001980)
#define UI_SLIDER_BAR_ADDRESS UINT64_C(0x9200001b60)
#define UI_WIDGET_SLOTS_ADDRESS UINT64_C(0x9200001d40)
#define UI_SEPARATOR_ADDRESS UINT64_C(0x9200001e78)
#define UI_PREVIEW_HEADER_ADDRESS UINT64_C(0x9200002180)
#define UI_PREVIEW_TITLE_ADDRESS UINT64_C(0x92000021b0)
#define UI_PREVIEW_BODY_ADDRESS UINT64_C(0x92000021e0)
#define UI_PREVIEW_FOOTER_ADDRESS UINT64_C(0x9200002210)
#define UI_PREVIEW_DETAIL_ADDRESS UINT64_C(0x9200002240)
#define UI_SLIDER_FILL_ADDRESS UINT64_C(0x92000022a0)
#define UI_SLIDER_KNOB_ADDRESS UINT64_C(0x9200002480)
#define UI_SLIDER_KNOB_INNER_ADDRESS UINT64_C(0x9200002660)
#define UI_SCROLL_BAR_ADDRESS UINT64_C(0x9200002870)

/* ---- No clothing (VI-Patch "No clothing" v1.1) --------------------- */

/* The lock object every PLAYER_PED_ID-style handler loads into rdi, and the
 * generic acquire/release pair that operates on it. */
#define GAME_SCRIPT_LOCK (MALICE_GAME_BASE + UINT64_C(0xe5d3610))
#define GAME_LOCK (MALICE_GAME_BASE + UINT64_C(0x0001040))   /* (void *lock_object) acquire */
#define GAME_UNLOCK (MALICE_GAME_BASE + UINT64_C(0x0000ff0)) /* (void *lock_object) release */

/* Pad state array: four 0x5c0-byte pads, +0x30 held bits, +0x34 latched
 * (already consumed) bits.  D-pad Down = 0x4000, R3 = 0x0400. */
#define GAME_PAD_STATE (MALICE_GAME_BASE + UINT64_C(0xdf7fcb0))
#define GAME_PAD_STRIDE 0x5c0u

/* Streaming asset registry: 64-bit asset name -> 22-bit streaming slot, and
 * the request builder that appends a typed dependency to it. */
#define GAME_ASSET_LOOKUP (MALICE_GAME_BASE + UINT64_C(0x3043950))
#define GAME_ASSET_REQUEST (MALICE_GAME_BASE + UINT64_C(0x1e9b2e0))

/* Appearance requests: the 0x80-byte slot table (GAME_APPEARANCE_SLOTS) with
 * its entry count four bytes before the table, its lock, and the engine bodies
 * behind the appearance natives.  (GAME_APPEARANCE_COUNT/ITEMS are per-slot
 * fields at +0x4c/+0x50, not this count.) */
#define GAME_APPEARANCE_LOCK (MALICE_GAME_BASE + UINT64_C(0xb054400))
#define GAME_APPEARANCE_SLOT_COUNT (MALICE_GAME_BASE + UINT64_C(0xb061e1c))
#define GAME_APPEARANCE_ALLOC (MALICE_GAME_BASE + UINT64_C(0x277d8f0))    /* (&handle, &shared, kind) */
#define GAME_APPEARANCE_FILL (MALICE_GAME_BASE + UINT64_C(0x32e0600))     /* (ped, handle, mode) 0 = body only, 2 = full outfit */
#define GAME_APPEARANCE_SET_ITEM (MALICE_GAME_BASE + UINT64_C(0x5b2c930)) /* (&{item, variant}, handle, 0, 0) */
#define GAME_APPEARANCE_FREE (MALICE_GAME_BASE + UINT64_C(0x32dfee0))
#define GAME_APPEARANCE_APPLY (MALICE_GAME_BASE + UINT64_C(0x5b3f720)) /* (handle, 1, two callback contexts, four callbacks, noops) */
#define GAME_REQUEST_BUSY (MALICE_GAME_BASE + UINT64_C(0x3764ef0))     /* (token, type) -> resource still loading */
#define GAME_APPEARANCE_CB_PED (MALICE_GAME_BASE + UINT64_C(0x7c1b480))    /* load callback reading the ped handle */
#define GAME_APPEARANCE_CB_COPY8 (MALICE_GAME_BASE + UINT64_C(0x44a22e0))  /* copy an eight-byte handle */
#define GAME_APPEARANCE_CB_NOOP (MALICE_GAME_BASE + UINT64_C(0x0002a10))   /* empty callback */
#define GAME_APPEARANCE_CB_COMMIT (MALICE_GAME_BASE + UINT64_C(0x7c19cb0)) /* submit the applied request */
#define GAME_APPEARANCE_CB_COPY4 (MALICE_GAME_BASE + UINT64_C(0x038aef0))  /* copy a four-byte handle */
#define GAME_HASH_LOOKUP (MALICE_GAME_BASE + UINT64_C(0x3659da0))          /* (table, hash) -> entry */
#define GAME_MANDY_OUTFIT (MALICE_GAME_BASE + UINT64_C(0xe47c230))         /* table pointer for outfit 0x8241e9c0 */

/* ---- data constants (hashes, not addresses) ----------------------- */

#define GAME_WARDROBE_BASE_VARIANT UINT64_C(0x44e21c90) /* "base" variant hash */
#define GAME_CPED_TYPE_HASH UINT64_C(0x94821659)        /* joaat("CPed") for the ped vtable test */
#define GAME_MANDY_MODEL_HASH UINT64_C(0xd7c0cdff)      /* cs_mandy model hash */
#define GAME_MANDY_CHARACTER_ID UINT64_C(0x95460bfdb3907738) /* cs_mandy 64-bit asset name */
#define GAME_MANDY_STREAM_HASH UINT64_C(0xefe7506b)     /* appearance entry added to the stream request */
#define GAME_MANDY_OUTFIT_HASH UINT64_C(0x8241e9c0)     /* Mandy's default outfit item */
#define GAME_NC_BODY_ITEM UINT64_C(0xde172cc1)          /* body drawable used by the strip path */

/* ---- preview sprite dictionary ------------------------------------ */

#define UI_PREVIEW_BLIP_DICTIONARY UINT64_C(0x6d1cc0f2d54799bb)

#endif

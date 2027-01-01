#ifndef MALICE_MISSION_H
#define MALICE_MISSION_H

#include <stdbool.h>
#include <stdint.h>

#define MISSIONS 112
#define MISSION_PARTS 146
#define MISSION_HUBS 45
typedef struct Mission {
	uint32_t title; /* hash of its name */
	uint8_t first, parts, chapter, setup; /* setup: the game starts it by itself, there is nothing to go to */
} Mission;
typedef struct MissionPart {
	uint32_t id;
	uint32_t skip;
} MissionPart;
extern const Mission kMissions[MISSIONS];
extern const MissionPart kMissionParts[MISSION_PARTS];
extern const uint32_t kMissionHub[MISSION_HUBS][2]; /* a mission, and what has to be open for it to be offered */

/* What a replay has changed in the story.  The loader's helper keeps it in /data/malice/config/replay.bin (main.c,
 * keep_serve), so the marks can be put back even when the game was closed in the middle. */
#define REPLAY_MAGIC UINT32_C(0x594c5052)
#define REPLAY_STEPS 12
typedef struct ReplayStep {
	uint32_t kind, id;
} ReplayStep;
typedef struct ReplayMail {
	uint32_t magic, version;
	volatile int32_t changed, loaded; /* menu: counts up; helper: 1 = the file was read or there is none */
	int32_t active, mission, steps, clock; /* clock: the hour it was, + 1; 0 = left alone */
	uint32_t id, before; /* before: the flags it had */
	float back[4]; /* where the player was: x, y, z, heading */
	uint64_t key[2];
	ReplayStep step[REPLAY_STEPS];
	uint8_t done[MISSION_PARTS + 6]; /* which parts the story had done, to know it is the same story */
} ReplayMail;
_Static_assert(sizeof(ReplayMail) == 320, "the loader's REPLAY_SIZE");
extern ReplayMail g_replay;

extern int32_t g_rpOn;    /* X on a tile of the Story Recap replays the mission */
extern int32_t g_rpLog[8]; /* phase, mission, result, steps done, steps refused, marker, times X was seen there, wait */
extern char g_rpText[64];
extern volatile int32_t g_rpReq; /* the menu's row: 1 = stop */

/* The texts the game looked up last while the pause menu is open (code_stubs.c, stub_text). */
extern int32_t g_txOn;
extern uint32_t g_txN, g_txSeen[1024];

void mission_pad(uint32_t* pad); /* controller side, every frame */
void mission_tick(void);         /* script side, every frame */
bool mission_played(void);       /* one of the story's missions is being played */
bool mission_replaying(void);    /* a replay is on, from the question to the end */
bool mission_busy(void);         /* marks are still to be put back, and can be */
void mission_unload(void);

/* doors.c, script side */
extern volatile int32_t g_drReq; /* 1 open the locked doors near the player, 2 put them back */
extern int32_t g_drLog[4];
void doors_tick(void);
void doors_open(bool quiet);
void doors_hold(void); /* the big ones that were opened, should the game have closed them since */
bool doors_back(void);
bool pause_menu(void);
#endif

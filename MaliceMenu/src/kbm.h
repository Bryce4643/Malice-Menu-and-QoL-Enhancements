#ifndef MALICE_KBM_H
#define MALICE_KBM_H
#include <stdbool.h>
#include <stdint.h>

/* Keyboard and mouse.  The game cannot open USB devices, so the loader reads them and writes this, in one piece
 * (MaliceLoader/source/keyboard.c has the same layout). */
typedef struct KbmMail {
	uint32_t beat;    /* goes up with every write; the loader writes at least five times a second */
	uint32_t have;    /* 1 a keyboard, 2 a mouse */
	uint32_t keys[8]; /* a bit for each key that is down: USB key numbers, KEY_MOUSE and up for the mouse */
	int32_t x, y, wheel; /* all movement since the start, added up */
} KbmMail;
#define KEY_MOUSE 0xf0

extern int32_t g_kmOn, g_kmSpeed, g_kmAimSpeed, g_kmInvert;
extern KbmMail g_kmMail;
extern char g_kmText[24];
extern int32_t g_kmRide; /* 0 on foot, 1 in a vehicle, 2 in the air */
extern int32_t g_kmUsed; /* the last thing touched was the keyboard or the mouse, not the controller */

void kbm_pad(uint32_t* pad); /* every controller read: adds the keys and the mouse to it */
void kbm_init(void);

/* code_stubs.c */
extern uint32_t g_kmHits, g_kmClock, g_kmHold;
extern uint64_t g_kmTurn, g_kmFrame; /* two floats each: turn to the left, turn up, in radians */
extern uintptr_t g_goClock, g_goTime, g_goFollow, g_goFollowEnd;
#endif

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

extern int32_t g_kmPoint;
extern int32_t g_kmOn, g_kmSpeed, g_kmAimSpeed, g_kmInvert;
extern KbmMail g_kmMail;
extern char g_kmText[24];
extern int32_t g_kmRide; /* 0 on foot, 1 in a vehicle, 2 in the air */
extern int32_t g_kmUsed; /* the last thing touched was the keyboard or the mouse, not the controller */

void kbm_pad(uint32_t* pad); /* every controller read: adds the keys and the mouse to it */
void kbm_init(void);
void kbm_late(void);

/* code_stubs.c */
extern uint32_t g_kmHits, g_kmClock, g_kmHold;
extern uint64_t g_kmTurn, g_kmFrame; /* two floats each: turn to the left, turn up, in radians */
extern uintptr_t g_goClock, g_goTime, g_goFollow, g_goFollowEnd;

#define KBM_KEYS 40
extern uint8_t g_kmKey[KBM_KEYS];         /* the key for each row of the table in kbm.c */
extern int32_t g_kmSaved[KBM_KEYS / 2]; /* the same for the settings file, two in a number */
extern int32_t g_kmAsk, g_kmType; /* type: a letter for the search, 8 = take one away */
extern char g_kmName[KBM_KEYS][20];
void kbm_ask(int row);                             /* wait for a key for this row, from 1; 0: all back to the first set; -1: loaded */
unsigned kbm_picture(uint32_t icon, bool menu);    /* the key for one of the game's button pictures, 0 = none */
unsigned kbm_move_key(int way);                    /* forward, right, back, left */
#endif

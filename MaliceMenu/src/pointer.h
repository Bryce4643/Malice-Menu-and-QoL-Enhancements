#ifndef MALICE_POINTER_H
#define MALICE_POINTER_H
#include <stdint.h>

/* The mouse in the game's own menus.  kbm.c (controller thread) moves the arrow and presses what is asked for,
 * pointer.c (the game's UI thread) looks what is under it. */
enum { POINTER_NO, POINTER_ARROW, POINTER_MAP };
extern volatile int32_t g_ptState, g_ptLive;  /* what the screen in front is; counts down when nobody looks any more */
extern volatile float g_ptX, g_ptY;           /* on the game's grid of 3840 x 2160 */
extern volatile uint32_t g_ptClicks;
extern volatile int32_t g_ptAsk;              /* a button to press once, its bit number; 0 when done */
extern volatile int32_t g_mapLive;            /* the map takes the mouse itself; counts down when it does not any more */
extern uintptr_t g_mapOrig;
void pointer_tick(uintptr_t view);            /* every screen, every picture */
#endif

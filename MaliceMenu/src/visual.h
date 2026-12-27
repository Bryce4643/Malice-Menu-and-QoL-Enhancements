#ifndef MALICE_VISUAL_H
#define MALICE_VISUAL_H
#include <stdbool.h>
#include <stdint.h>

/* Once per script frame: brings the game's code in line with the menu's rows. */
void visual_tick(void);
/* Whether any of the game's code is still changed (asked before the menu is taken out). */
bool visual_busy(void);

/* look.c */
void look_init(void);
void look_script(void); /* once per script frame */
void look_pad(uint32_t* pad); /* every controller read */
bool look_busy(void);
void look_preset(int which);
void look_slot(uint8_t* to, const uint8_t* from);
void look_cross(uint8_t* element, void* screen);

bool visual_on(int option); /* its places are changed right now */
#endif

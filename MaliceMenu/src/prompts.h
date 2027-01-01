#ifndef MALICE_PROMPTS_H
#define MALICE_PROMPTS_H
#include <stdbool.h>
#include <stdint.h>
/* The game's own button pictures become keys while the keyboard and mouse are used.  Called for every screen of the
 * game, each time that screen is next. */
void prompts_tick(uintptr_t view);
/* The mouse pointer on a screen of the game; false: it could not be drawn. */
bool prompts_arrow(uintptr_t view, bool on, float x, float y);
#endif

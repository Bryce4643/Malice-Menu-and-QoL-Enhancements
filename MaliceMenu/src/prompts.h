#ifndef MALICE_PROMPTS_H
#define MALICE_PROMPTS_H
#include <stdint.h>
/* The game's own button pictures become keys while the keyboard and mouse are used.  Called for every screen of the
 * game, each time that screen is next. */
void prompts_tick(uintptr_t view);
#endif

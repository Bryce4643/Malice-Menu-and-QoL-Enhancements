#ifndef MALICE_SCENE_H
#define MALICE_SCENE_H

#include <stdbool.h>
#include <stdint.h>

/* The header of the menu: a sunset city with the neon name, and a police helicopter that searches it.
 * The first time the menu is opened the helicopter flies past the player, filling the screen, and
 * leads the eye into the header while the city comes up (scene_tick). */
void scene_init(void* movie); /* the place of the header in the drawing order */
void scene_tick(void* movie, bool visible);
bool scene_ready(void); /* false: the plain header title stands in */

extern const uint8_t kLogoLen[6];   /* tables/scene_logo.c */
extern const int16_t kLogoAt[227][2];

#endif

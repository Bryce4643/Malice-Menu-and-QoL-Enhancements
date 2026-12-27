#ifndef MALICE_TELEPORT_H
#define MALICE_TELEPORT_H

#include "types.h"

void teleport_tick(void);
int wear_lead(int who); /* the player as Jason (1) or Lucia (2): 1 done, 0 on the way, -1 not possible */
bool wear_busy(void);
int ped_maker(uint64_t hash, const float position[3], Entity* out);

#endif

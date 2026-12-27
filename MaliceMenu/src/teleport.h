#ifndef MALICE_TELEPORT_H
#define MALICE_TELEPORT_H

#include "types.h"

void teleport_tick(void);
int ped_maker(uint64_t hash, const float position[3], Entity* out);

#endif

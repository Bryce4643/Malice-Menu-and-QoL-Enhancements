/* Of the old menu's teleport file the plugins need the clothes (a uniform) and the game's texts, not its teleports. */
#include "teleport.c"

void plug_world_tick(void)
{
	model_tick();
	wear_tick();
	label_refresh();
}

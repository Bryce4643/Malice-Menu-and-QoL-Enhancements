#ifndef MALICE_GFX_H
#define MALICE_GFX_H

#include <stdint.h>
#include <stdbool.h>

#include "layout.h"

void gfx_tick(void* hud);
void gfx_clear(void* hud);
void speedo_init(void* movie);
void speedo_draw(void* movie);
void texts_draw(void* movie);
void switches_init(void* movie);
void switches_tick(void* movie);
void switch_row(void* movie, int row, const int32_t* value);
bool switches_ready(void);
void intro_init(void);
void intro_tick(void* movie);
void fps_draw(void* movie);
typedef struct WalkNode {
	int16_t parent, kids;
	uint32_t type;
	float alpha, x, y;
	int8_t visible;
	char name[43];
} WalkNode;
void rect(void* movie, void* field, int color, double x, double y, double width, double height, double alpha);
bool txd_ready(uintptr_t dictionary);
void anim_make(void* movie, void* state, uint32_t index);
void sep_draw(void* movie, int graphics_index, uint32_t text_index, const char* label);

#endif

#ifndef MALICE_ART_H
#define MALICE_ART_H

#include "types.h"
#include <stdbool.h>
#include <stdint.h>

/* The menu's colours. */
#define MALICE_RED 0xE0242F
#define MALICE_RED_DARK 0x9D1721
#define MALICE_TRACK 0x995C61

/* Where row labels start: the main menu leaves room for an icon. */
#define MALICE_ICON_LABEL_X 2890.0

typedef struct MalicePoly {
	uint32_t color;
	uint16_t first, count;
} MalicePoly;

/* Points are tenths of a menu pixel; ranges are header, selection, footer. */
extern const MalicePoly kMalicePoly[];
extern const int16_t kMalicePoint[][2];
extern const uint16_t kMaliceRange[3][2];

void malice_init(void* movie);
bool malice_tick(void* movie); /* true once, on the frame the artwork becomes ready */
bool malice_ready(void);
void malice_select(void* movie, int row);
void malice_layout(void* movie, int rows, int selected_row, bool visible);

/* The white pictures before the rows that open a page (tables/icons.c). */
#include "icon_ids.h"
typedef struct IconPath {
	uint16_t first, count;
	uint8_t outer; /* 0: a hole in the outline before it */
} IconPath;
typedef struct MenuIcon {
	uint16_t first, count; /* paths */
} MenuIcon;
extern const int16_t kIconPoint[][2];
extern const IconPath kIconPath[];
extern const MenuIcon kIcon[ICONS];
int row_icon(const MenuItem* item); /* icon_rows.c; -1: none */

#endif

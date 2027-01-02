/* The ratings of the highlighted vehicle, under its picture (hook_picture.inc), as 0.8 shows them.
 * Included at the end of speedo.c. */
#include "malice.h"

extern const uint8_t kVehStats[327][5];

/* under the picture: its left edge, width and lower edge, in the menu's 3840 x 2160 */
#define STATS_X 2012.0
#define STATS_WIDE 768.0
#define STATS_Y 1036.0
#define STATS_ROW 84.0

static UiValue s_statsBack, s_statsTrack[4], s_statsFill[4], s_statsName[4], s_statsValue[4];
static int s_statsDrawn = -1;

static void veh_stats_init(void* movie)
{
	s_statsDrawn = -1;
	new_field(movie, &s_statsBack);
	for (int i = 0; i < 4; ++i) new_field(movie, &s_statsTrack[i]);
	for (int i = 0; i < 4; ++i) new_field(movie, &s_statsFill[i]);
	for (int i = 0; i < 4; ++i) new_field(movie, &s_statsName[i]), new_field(movie, &s_statsValue[i]);
}

static void veh_stats_show(void* movie, bool on)
{
	show(movie, &s_statsBack, on);
	for (int i = 0; i < 4; ++i) {
		show(movie, &s_statsTrack[i], on);
		show(movie, &s_statsFill[i], on);
		show(movie, &s_statsName[i], on);
		show(movie, &s_statsValue[i], on);
	}
}

void veh_stats_draw(void* movie)
{
	static const char* const name[4] = {"Top speed", "Acceleration", "Braking", "Handling"};
	if (!s_statsBack.type) return;
	MenuItem item;
	char label[192];
	/* action 25 is "spawn this vehicle"; arg indexes kVeh */
	int car = g_open && !g_ui_active && get_item(g_page, g_sel, &item, label) && item.action == 25 &&
	                  (uint32_t)item.arg < 327 && kVehStats[item.arg][4]
	              ? item.arg
	              : -1;
	int mph = g_spUnit & 1, now = car < 0 ? -1 : car * 2 + mph;
	if (now == s_statsDrawn) return;
	if (car >= 0) {
		const uint8_t* rating = kVehStats[car];
		rect(movie, &s_statsBack, 0xa0a0a, STATS_X, STATS_Y, STATS_WIDE, 4 * STATS_ROW + 24, 0.95);
		for (int i = 0; i < 4; ++i) {
			double y = STATS_Y + 8 + i * STATS_ROW, wide = STATS_WIDE - 48;
			double part = rating[i] < 250 ? rating[i] / 250.0 : 1;
			rect(movie, &s_statsTrack[i], 0x4a4a4e, STATS_X + 24, y + 66, wide, 10, 1);
			rect(movie, &s_statsFill[i], MALICE_RED, STATS_X + 24, y + 66, wide * part, 10, 1);
			/* the speed as a speed (rating times 1.8 km/h), the others out of 100 */
			int shown = i ? (rating[i] * 4 + 5) / 10 : mph ? (rating[i] * 1119 + 500) / 1000 : (rating[i] * 18 + 5) / 10;
			char html[512], text[24];
			char* end = layout_iapp(text, shown);
			for (const char* unit = i ? "" : mph ? " mph" : " km/h"; *unit;) *end++ = *unit++;
			*end = 0;
			html_c(html, "left", g_font[2], 39, name[i]);
			center_text(movie, &s_statsName[i], html, STATS_X + 18, STATS_WIDE - 36, y, 60);
			html_c(html, "right", g_font[2], 39, text);
			center_text(movie, &s_statsValue[i], html, STATS_X + 18, STATS_WIDE - 36, y, 60);
		}
	}
	if (car < 0 || s_statsDrawn < 0) veh_stats_show(movie, car >= 0);
	s_statsDrawn = now;
}

/* The Malice look: vector header, selection bar and footer, plus main-menu icons.
   Everything is drawn with the same Scaleform calls the scroll bar already uses. */
#include "malice.h"
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "pad.h"
#include "scene.h"
#include "finder.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)

#define LEFT 2804.0
#define TOP 367.0
#define ROWS_TOP 604.0
#define ICON_UNIT 0.0172 /* pixels per hundredth of the 24 x 24 grid the icons are drawn on */
#define POLYS_PER_FRAME 24

/* Shapes for the rows' icons: each holds one drawing and serves any row that wants that one. */
#define ICON_SHAPES 32
#define ICON_POINTS 300 /* about how much outline is drawn in one frame */
static UiValue s_shape[3], s_graphics[3], s_icon[ICON_SHAPES];
static int8_t s_iconWant[ICON_SHAPES], s_iconHas[ICON_SHAPES]; /* -1: none */
static bool s_iconOn[ICON_SHAPES];
static double s_width[3];
static int s_group, s_poly;
static bool s_failed, s_ready;

static UiValue value(uint32_t type, uint64_t bits)
{
	return (UiValue){UINT64_MAX, UINT64_MAX, 0, type, 0, bits, 0};
}

static UiValue number(double d)
{
	union {
		double d;
		uint64_t u;
	} bits = {.d = d};
	return value(5, bits.u);
}

static void set(void* movie, UiValue* object, const char* name, UiValue v)
{
	if (!object->type) return;
	*UI_SCRATCH = v;
	SET(movie, object->value, name, UI_SCRATCH, 0, 0);
}

static double get_number(void* movie, UiValue* object, const char* name)
{
	union {
		uint64_t u;
		double d;
	} bits;
	*UI_SCRATCH = value(0, 0);
	if (!GET(movie, object->value, name, UI_SCRATCH, 0, 0) || UI_SCRATCH->type != 5) return 0;
	bits.u = UI_SCRATCH->value;
	return bits.d;
}

static void call2(void* movie, UiValue* graphics, const char* method, double a, double b)
{
	UiValue args[2] = {number(a), number(b)};
	INVOKE(movie, graphics->value, 0, method, args, 2);
}

/* Must run after the panel background is created and before the row texts. */
void malice_init(void* movie)
{
	s_group = 1; /* 0, the old header picture, is the scene's place now */
	s_poly = kMaliceRange[1][0];
	s_failed = s_ready = false;
	for (unsigned i = 0; i < 3; ++i) {
		s_shape[i] = s_graphics[i] = value(0, 0);
		if (!CREATE(movie, &s_shape[i], "flash.display.Shape", 0, 0, 0) ||
		    !GET(movie, s_shape[i].value, "graphics", &s_graphics[i], 0, 0) || !s_graphics[i].type) {
			s_failed = true;
			continue;
		}
		set(movie, &s_shape[i], "visible", value(2, 0));
		set(movie, &s_shape[i], "x", number(LEFT));
		set(movie, &s_shape[i], "y", number(i ? ROWS_TOP : TOP));
		INVOKE(movie, UI_ROOT, 0, "addChild", &s_shape[i], 1);
		stage_note(UI_ROOT, &s_shape[i]);
		if (!i) scene_init(movie); /* the header's scene, above its background */
	}
	for (unsigned i = 0; i < ICON_SHAPES; ++i) {
		s_iconWant[i] = s_iconHas[i] = -1;
		s_iconOn[i] = false;
		s_icon[i] = value(0, 0);
		if (!CREATE(movie, &s_icon[i], "flash.display.Shape", 0, 0, 0)) {
			s_icon[i] = value(0, 0);
			continue;
		}
		set(movie, &s_icon[i], "visible", value(2, 0));
		INVOKE(movie, UI_ROOT, 0, "addChild", &s_icon[i], 1);
		stage_note(UI_ROOT, &s_icon[i]);
	}
}

static void draw_poly(void* movie, UiValue* graphics, const MalicePoly* poly)
{
	const int16_t(*p)[2] = &kMalicePoint[poly->first];
	call2(movie, graphics, "beginFill", poly->color, 1.0);
	call2(movie, graphics, "moveTo", p[0][0] * 0.1, p[0][1] * 0.1);
	for (unsigned i = 1; i < poly->count; ++i) call2(movie, graphics, "lineTo", p[i][0] * 0.1, p[i][1] * 0.1);
	call2(movie, graphics, "lineTo", p[0][0] * 0.1, p[0][1] * 0.1);
	INVOKE(movie, graphics->value, 0, "endFill", 0, 0);
}

/* A few polygons per frame, so building the artwork never causes a hitch. */
static bool draw_step(void* movie)
{
	if (s_ready || s_failed) return false;
	for (int n = 0; n < POLYS_PER_FRAME; ++n) {
		draw_poly(movie, &s_graphics[s_group], &kMalicePoly[s_poly]);
		if (++s_poly < kMaliceRange[s_group][1]) continue;
		/* What a call returns says little; the finished shape must measure 805 wide. */
		s_width[s_group] = get_number(movie, &s_shape[s_group], "width");
		if (s_width[s_group] < 795 || s_width[s_group] > 815) {
			s_failed = true;
			return false;
		}
		if (++s_group == 3) {
			s_ready = true;
			return true;
		}
		s_poly = kMaliceRange[s_group][0];
	}
	return false;
}

/* The shapes that want another drawing, a little outline each frame.  The holes of an outline are drawn in
 * the same fill, the other way round. */
static void draw_icons(void* movie)
{
	if (!g_iconsOn || !s_ready) return;
	int points = 0;
	for (int k = 0; k < ICON_SHAPES && points < ICON_POINTS; ++k) {
		if (s_iconWant[k] == s_iconHas[k] || s_iconWant[k] < 0 || !s_icon[k].type) continue;
		const MenuIcon* icon = &kIcon[s_iconWant[k]];
		UiValue graphics = value(0, 0);
		if (GET(movie, s_icon[k].value, "graphics", &graphics, 0, 0) && graphics.type) {
			INVOKE(movie, graphics.value, 0, "clear", 0, 0);
			for (int i = 0; i < icon->count; ++i) {
				const IconPath* path = &kIconPath[icon->first + i];
				const int16_t(*p)[2] = &kIconPoint[path->first];
				if (path->outer) {
					if (i) INVOKE(movie, graphics.value, 0, "endFill", 0, 0);
					call2(movie, &graphics, "beginFill", 0xFFFFFF, 1.0);
				}
				call2(movie, &graphics, "moveTo", p[0][0] * ICON_UNIT, p[0][1] * ICON_UNIT);
				for (unsigned n = 1; n <= path->count; ++n)
					call2(movie, &graphics, "lineTo", p[n % path->count][0] * ICON_UNIT, p[n % path->count][1] * ICON_UNIT);
				points += path->count;
			}
			INVOKE(movie, graphics.value, 0, "endFill", 0, 0);
		}
		ui_drop(&graphics);
		s_iconHas[k] = s_iconWant[k];
		if (s_iconOn[k]) set(movie, &s_icon[k], "visible", value(2, 1));
	}
}

/* Debug menu: can this game's Scaleform show a picture made from raw pixels?
 * A 32 x 18 test card, one row per frame, then Bitmap on the stage. */
#define PIC_W 32
#define PIC_H 18
static void picture_test(void* movie)
{
	static UiValue data, bitmap;
	static int step;
	if (g_picTest == 1) {
		if (bitmap.type) {
			set(movie, &bitmap, "visible", value(2, 0));
			bitmap = value(0, 0);
			g_picTest = 0;
			return;
		}
		UiValue args[4] = {number(PIC_W), number(PIC_H), value(2, 0), number(0xff202020u)};
		data = bitmap = value(0, 0);
		/* The create call's result means nothing here, and width is an int, not a Number. */
		CREATE(movie, &data, "flash.display.BitmapData", args, 4, 0);
		g_picSeen[0] = data.type != 0;
		step = 0;
		g_picTest = data.type ? 2 : 0;
	} else if (g_picTest == 2) {
		bool good = true;
		for (int x = 0; x < PIC_W; ++x) {
			uint32_t color = 0xff000000u | (uint32_t)(x * 8) << 16 | (uint32_t)(step * 14) << 8 | (uint32_t)(255 - x * 8);
			UiValue args[3] = {number(x), number(step), number(color)};
			good &= INVOKE(movie, data.value, 0, "setPixel32", args, 3);
		}
		g_picSeen[2] += good;
		if (++step == PIC_H) g_picTest = 3;
	} else if (g_picTest == 3) {
		UiValue args[1] = {data};
		CREATE(movie, &bitmap, "flash.display.Bitmap", args, 1, 0);
		g_picSeen[3] = bitmap.type != 0;
		if (bitmap.type) {
			g_picSeen[4] = get_number(movie, &bitmap, "width");
			set(movie, &bitmap, "x", number(2200));
			set(movie, &bitmap, "y", number(ROWS_TOP));
			set(movie, &bitmap, "scaleX", number(17));
			set(movie, &bitmap, "scaleY", number(17));
			g_picSeen[5] = INVOKE(movie, UI_ROOT, 0, "addChild", &bitmap, 1);
			stage_note(UI_ROOT, &bitmap);
			g_picSeen[6] = get_number(movie, &bitmap, "width");
		}
		g_picTest = 0;
	}
}

bool malice_tick(void* movie)
{
	if (g_picTest) picture_test(movie);
	bool drawn = draw_step(movie);
	draw_icons(movie);
	return drawn;
}

bool malice_ready(void)
{
	return s_ready;
}

void malice_select(void* movie, int row)
{
	set(movie, &s_shape[1], "y", number(ROWS_TOP + row * 64.0));
}

void malice_layout(void* movie, int rows, int selected_row, bool visible)
{
	malice_select(movie, selected_row);
	set(movie, &s_shape[2], "y", number(ROWS_TOP + rows * 64.0));
	for (unsigned i = 0; i < 3; ++i) set(movie, &s_shape[i], "visible", value(2, visible && s_ready));
	bool used[ICON_SHAPES] = {0};
	if (visible && g_iconsOn) {
		for (int row = 0; row < rows && row < 18; ++row) {
			MenuItem item;
			char label[192];
			int index = g_first + row;
			if (!get_item(g_page, index, &item, label) || row_off(&item)) continue;
			int icon = row_icon(&item);
			/* a favorite's star stands in the same place */
			if (icon < 0 || (g_page != PAGE_FAVORITES && row_favorite(g_page, index))) continue;
			/* one that holds this drawing, else one never used, else any other that is free */
			int k = -1;
			for (int i = 0; i < ICON_SHAPES && k < 0; ++i)
				if (!used[i] && s_iconWant[i] == icon) k = i;
			for (int i = 0; i < ICON_SHAPES && k < 0; ++i)
				if (!used[i] && s_iconWant[i] < 0) k = i;
			for (int i = ICON_SHAPES - 1; i >= 0 && k < 0; --i)
				if (!used[i]) k = i;
			if (k < 0) continue;
			used[k] = true;
			s_iconWant[k] = (int8_t)icon;
			set(movie, &s_icon[k], "x", number(LEFT + 43.0));
			set(movie, &s_icon[k], "y", number(ROWS_TOP + row * 64.0 + 32.0));
		}
	}
	for (int i = 0; i < ICON_SHAPES; ++i) {
		s_iconOn[i] = used[i];
		set(movie, &s_icon[i], "visible", value(2, used[i] && s_iconHas[i] == s_iconWant[i]));
	}
}

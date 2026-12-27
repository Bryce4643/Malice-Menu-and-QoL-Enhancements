/* The Malice look: vector header, selection bar and footer, plus main-menu icons.
   Everything is drawn with the same Scaleform calls the scroll bar already uses. */
#include "malice.h"
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "pad.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)

#define LEFT 2804.0
#define TOP 367.0
#define ROWS_TOP 604.0
#define ICON_SIZE 44.0
#define POLYS_PER_FRAME 24

/* Main-menu icons, keyed by the page each row opens. */
static const struct {
	int32_t page;
	uint64_t dictionary;
	const char* url;
} kIcon[] = {
    {72, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1441704381"}, /* blip_favorite_item */
    {45, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/50730424"}, /* blip_ambient_marker_heart */
    {19, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/985836516"}, /* blip_ambient_store_clothes */
    {50, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/944799794"}, /* blip_ambient_music_player */
    {47, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1948792581"}, /* blip_index_weapons */
    {46, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/14630035"}, /* blip_ambient_marker_star */
    {37, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1505243525"}, /* blip_index_vehicles */
    {11, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1650672734"}, /* blip_waypoint */
    {29, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/1868768955"}, /* blip_ambient_umbrella */
    {53, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/1281439051"}, /* blip_ambient_toolbox */
    {52, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1360941341"}, /* blip_ambient_partner */
    {69, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/1795287611"}, /* blip_ambient_photo */
    {58, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1804762412"}, /* blip_ambient_cash */
    {57, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-356951192"}, /* blip_app_setting */
    {75, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/2077545428"}, /* blip_ambient_info */
    {1, UINT64_C(0x6d1cc0f2d54799bb), "img://7862371198674901435/-1225185310"}, /* blip_ambient_computer */
};
#define ICONS (sizeof kIcon / sizeof kIcon[0])

static UiValue s_shape[3], s_graphics[3], s_loader[ICONS], s_request[ICONS];
static double s_icon_w[ICONS], s_icon_h[ICONS]; /* 0 until the texture has loaded */
static double s_width[3];
static int s_group, s_poly;
static bool s_failed, s_ready;
static uint32_t s_icon_due;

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
	s_group = s_poly = 0;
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
	}
	for (unsigned i = 0; i < ICONS; ++i) {
		UiValue url = value(6, (uintptr_t)kIcon[i].url);
		s_icon_w[i] = s_icon_h[i] = 0;
		s_request[i] = s_loader[i] = value(0, 0);
		if (!CREATE(movie, &s_request[i], "flash.net.URLRequest", &url, 1, 0)) {
			s_request[i] = value(0, 0);
			continue;
		}
		if (!CREATE(movie, &s_loader[i], "flash.display.Loader", 0, 0, 0)) {
			s_loader[i] = value(0, 0);
			continue;
		}
		set(movie, &s_loader[i], "visible", value(2, 0));
		INVOKE(movie, UI_ROOT, 0, "addChild", &s_loader[i], 1);
		stage_note(UI_ROOT, &s_loader[i]);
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

/* Every colour of the picture becomes white, its outline stays.  Not the gear: an app's icon may be drawn on a plate, which would hide it. */
static void icon_white(void* movie, UiValue* loader)
{
	static const double white[8] = {0, 0, 0, 1, 255, 255, 255, 0};
	UiValue args[8], color = value(0, 0), transform = value(0, 0);
	for (int i = 0; i < 8; ++i) args[i] = number(white[i]);
	if (CREATE(movie, &color, "flash.geom.ColorTransform", args, 8, 0) &&
	    GET(movie, loader->value, "transform", &transform, 0, 0) && transform.type)
		SET(movie, transform.value, "colorTransform", &color, 0, 0);
}

static bool load_icons(void* movie)
{
	bool loaded = false;
	if (!g_iconsOn || (int32_t)((uint32_t)g_frame - s_icon_due) < 0) return false;
	s_icon_due = (uint32_t)g_frame + 15;
	for (unsigned i = 0; i < ICONS; ++i) {
		if (s_icon_w[i] > 0 || !s_loader[i].type) continue;
		double w = get_number(movie, &s_loader[i], "width"), h = get_number(movie, &s_loader[i], "height");
		if (w > 0 && h > 0) {
			s_icon_w[i] = w;
			s_icon_h[i] = h;
			if (kIcon[i].page != 57) icon_white(movie, &s_loader[i]);
			loaded = true;
		} else if (txd_ready(kIcon[i].dictionary)) {
			INVOKE(movie, s_loader[i].value, 0, "load", &s_request[i], 1);
		}
	}
	return loaded;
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
	bool drawn = draw_step(movie), loaded = load_icons(movie);
	return drawn || loaded;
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
	bool shown[ICONS] = {0};
	if (visible && g_page == 0 && g_iconsOn) {
		for (int row = 0; row < rows; ++row) {
			MenuItem item;
			char label[192];
			if (!get_item(0, g_first + row, &item, label)) continue;
			for (unsigned i = 0; i < ICONS; ++i) {
				if (kIcon[i].page != item.page || s_icon_w[i] <= 0) continue;
				double side = s_icon_w[i] > s_icon_h[i] ? s_icon_w[i] : s_icon_h[i], scale = ICON_SIZE / side;
				set(movie, &s_loader[i], "scaleX", number(scale));
				set(movie, &s_loader[i], "scaleY", number(scale));
				set(movie, &s_loader[i], "x", number(LEFT + 43.0 - s_icon_w[i] * scale * 0.5));
				set(movie, &s_loader[i], "y", number(ROWS_TOP + row * 64.0 + 32.0 - s_icon_h[i] * scale * 0.5));
				shown[i] = true;
			}
		}
	}
	for (unsigned i = 0; i < ICONS; ++i) set(movie, &s_loader[i], "visible", value(2, shown[i]));
}

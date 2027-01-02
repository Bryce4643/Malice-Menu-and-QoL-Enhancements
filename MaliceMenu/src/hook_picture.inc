/* The picture of the highlighted vehicle, left of the menu.  It is a sprite of the game's own: looked up or
 * registered, waited for, then asked to be drawn again every frame, as 0.8 does (01.003.001).
 * Included by hooks.c after hook_vehicle.inc; PC test in port-work/out/picture-test. */
extern const uint64_t kVehPicture[327];

#ifndef PICTURE_CALLS
#define PICTURE_GAME(rva) (MALICE_GAME_BASE + UINT64_C(rva))
static int32_t picture_find(uint64_t code) /* -1: the game does not have it registered */
{
	return ((int32_t (*)(uint64_t))PICTURE_GAME(0x244f4c0))(code);
}
static int32_t picture_register(uint64_t code) /* -1: it cannot be */
{
	uint64_t request[6] = {0, 1, 8, 0, 0, code};
	return ((int32_t (*)(uint64_t*))PICTURE_GAME(0x6c8cda0))(request);
}
static void picture_release(int32_t index) { ((void (*)(int32_t))PICTURE_GAME(0x3fe8f00))(index); }
static bool picture_loaded(uint64_t code) { return nat_call(PICTURE_GAME(0x6c81a50), &code, 1) & 1; }
static void picture_draw(const uint64_t args[15]) { nat_call(PICTURE_GAME(0x6aa6090), args, 15); }
#endif

/* As many as 0.8 keeps.  One that we registered is released only once it has not been drawn for a few frames. */
#define PICTURES 4
#define PICTURE_REST 5
static struct Picture {
	uint64_t code;
	int32_t index;
	uint32_t used; /* the frame it was last wanted */
	bool owned, loaded;
} s_pictures[PICTURES];
static uint32_t s_pictureFrame;

static void picture_drop(struct Picture* p)
{
	if (p->code && p->owned) picture_release(p->index);
	*p = (struct Picture){0};
}

static struct Picture* picture_get(uint64_t code)
{
	struct Picture* oldest = s_pictures;
	for (int i = 0; i < PICTURES; ++i) {
		struct Picture* p = &s_pictures[i];
		if (p->code == code) return p;
		if (!p->code || (oldest->code && p->used < oldest->used)) oldest = p;
	}
	/* all four still fresh (scrolling fast): this frame goes without */
	if (oldest->code && s_pictureFrame - oldest->used < PICTURE_REST) return NULL;
	picture_drop(oldest);
	int32_t index = picture_find(code);
	bool owned = false;
	if (index == -1) {
		index = picture_register(code);
		owned = true;
	}
	if (index == -1) return NULL;
	*oldest = (struct Picture){.code = code, .index = index, .owned = owned};
	return oldest;
}

static uint64_t picture_wanted(void)
{
	if (!g_open || g_ui_active) return 0;
	MenuItem item;
	char label[192];
	/* action 25 is "spawn this vehicle"; arg indexes kVeh. */
	if (!get_item(g_page, g_sel, &item, label) || item.action != 25 || (uint32_t)item.arg >= 327) return 0;
	return kVehPicture[item.arg];
}

static void veh_picture_tick(void)
{
	++s_pictureFrame;
	uint64_t code = picture_wanted();
	for (int i = 0; i < PICTURES; ++i) {
		struct Picture* p = &s_pictures[i];
		if (p->code && p->code != code && s_pictureFrame - p->used >= PICTURE_REST) picture_drop(p);
	}
	if (!code) return;
	struct Picture* p = picture_get(code);
	if (!p) return;
	p->used = s_pictureFrame;
	if (!p->loaded) p->loaded = picture_loaded(code);
	if (!p->loaded) return;
	/* in the menu's 3840 x 2160: 768 x 432, right edge just left of the panel */
	const uint64_t args[15] = {
		code, code,
		nat_float(2396.0f / 3840.0f), nat_float(820.0f / 2160.0f), /* the middle of it */
		nat_float(768.0f / 3840.0f), nat_float(432.0f / 2160.0f),
		nat_float(0.0f),       /* not turned */
		255, 255, 255, 255,    /* the picture's own colours, solid */
		nat_float(0.0f), nat_float(0.0f), nat_float(1.0f), nat_float(1.0f), /* the whole picture */
	};
	picture_draw(args);
}

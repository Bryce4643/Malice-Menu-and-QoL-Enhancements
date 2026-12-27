/* Saved vehicles, after Kerosene's (MIT, (c) ACDevkit) src/vehsaved.cpp: a slot holds the model and
 * every part fitted.  A car has at most one part of each category, so two cars are compared by category.
 * g_cars is both the store and the mailbox of the loader's file helper. */
#define CR_FIT NATIVE_0xF8D9720AB9633C40
#define CR_REMOVE NATIVE_0xBAF45734DD937C4E
#define CR_MAGIC 0x53524143u

static struct {
	int phase; /* 1 waiting for the spawner, 2 fitting */
	int slot, pass, at, timer, hits, fails;
	Entity car;
	uint32_t old[SAVED_PARTS]; /* taken off for a part that may not go on */
} s_cr;
static bool s_crLoaded;
static int s_crWait; /* the request the helper has: 1 write, 2 read */

static void cars_say(const char* a, const char* b, bool good)
{
	text_append(text_append(g_csText, a), b);
	++g_rev;
	hook_sound(good ? 0x45021b6f : 0xc9206cac);
}

static uint64_t car_model(intptr_t body)
{
	uintptr_t info = body && *(uint8_t*)(body + 0x30) == 2 ? *(uintptr_t*)(body + 0x20) : 0;
	return info ? *(uint64_t*)(info + 0x60) : 0;
}

static const VehicleCustomization* car_parts(intptr_t body)
{
	if (!body) return 0;
	intptr_t data = ((intptr_t (*)(uint32_t))(uintptr_t)GAME_VEHICLE_DATA_LOOKUP)(*(uint32_t*)(body + 0x9c));
	const VehicleCustomization* parts = (const VehicleCustomization*)data;
	return parts && parts->installed && parts->installed_count < 1024 ? parts : 0;
}

static SavedPart part_read(const VehicleCustomization* parts, uint32_t i)
{
	const uint8_t* item = (const uint8_t*)((const uintptr_t*)parts->installed)[i];
	if (!item) return (SavedPart){0, 0};
	const uint8_t* category = *(const uint8_t* const*)(item + 0x10);
	return (SavedPart){*(const uint32_t*)(item + 0x1c), category ? *(const uint32_t*)(category + 0xc) : 0};
}

/* Whether the part is on; *other is another part of its category. */
static bool part_on(const VehicleCustomization* parts, SavedPart want, uint32_t* other)
{
	bool on = false;
	*other = 0;
	for (uint32_t i = 0; i < parts->installed_count; ++i) {
		SavedPart p = part_read(parts, i);
		if (p.hash == want.hash)
			on = true;
		else if (p.hash && p.category == want.category)
			*other = p.hash;
	}
	return on;
}

static bool cars_save(Entity car, SavedCar* to)
{
	intptr_t body = veh_resolve(&car);
	uint64_t model = car_model(body);
	const VehicleCustomization* parts = car_parts(body);
	if (!model || !parts || !parts->installed_count || parts->installed_count > SAVED_PARTS) return false;
	memset(to, 0, sizeof *to);
	for (uint32_t i = 0; i < parts->installed_count; ++i) {
		SavedPart p = part_read(parts, i);
		if (p.hash) to->part[to->count++] = p;
	}
	to->model = model;
	return true;
}

static void cars_write(void)
{
	g_cars.magic = CR_MAGIC;
	g_cars.version = 1;
	g_cars.length = (int32_t)(sizeof g_cars - 16);
	g_cars.status = 0;
	s_crWait = 1;
	__atomic_store_n(&g_cars.request, 1, __ATOMIC_RELEASE);
}

/* The file is read once, a few seconds after the start; nothing is saved before that. */
static void cars_mail(void)
{
	static uint32_t asked;
	static int tries, had;
	uint32_t now = (uint32_t)g_frame;
	if (!s_crLoaded && !s_crWait && tries < 5 && now - asked > 150) {
		++tries;
		g_cars.status = 0;
		s_crWait = 2;
		__atomic_store_n(&g_cars.request, 2, __ATOMIC_RELEASE);
	}
	if (s_crWait != had) {
		had = s_crWait;
		asked = now;
	}
	if (!s_crWait) return;
	int status = __atomic_load_n(&g_cars.status, __ATOMIC_ACQUIRE);
	if (!status && now - asked < 900) return;
	if (!status) g_cars.request = 0;
	if (s_crWait == 2) {
		if (status == 1 || status == 2) s_crLoaded = true;
		if (status == 1 && (g_cars.magic != CR_MAGIC || g_cars.version != 1)) memset(g_cars.car, 0, sizeof g_cars.car);
		for (int i = 0; i < SAVED_CARS; ++i)
			if (g_cars.car[i].count > SAVED_PARTS) memset(&g_cars.car[i], 0, sizeof g_cars.car[i]);
		text_append(g_csText, s_crLoaded ? "ready" : "the saved vehicles could not be read");
		++g_rev;
	} else if (status == 1)
		cars_say("done", "", true);
	else
		cars_say("not written to the drive: ", status ? "file error" : "no file helper", false);
	s_crWait = 0;
	had = 0;
	asked = now;
	g_cars.status = 0;
}

static void cars_done(const SavedCar* want, const VehicleCustomization* parts, Entity car)
{
	int on = 0;
	uint32_t other;
	for (uint32_t i = 0; i < want->count; ++i) {
		if (part_on(parts, want->part[i], &other))
			++on;
		else if (s_cr.old[i] && !other) /* refused: what was there before goes back on */
			veh_native_token(CR_FIT, car, s_cr.old[i]);
	}
	char* end = number_append(g_csText, on);
	end = text_append(end, " of ");
	end = number_append(end, want->count);
	text_append(end, " parts on");
	++g_rev;
	hook_sound(0x45021b6f);
	g_csLog[0] = on;
	g_csLog[1] = (int32_t)want->count;
	g_csLog[2] = (int32_t)parts->installed_count;
	s_cr.phase = 0;
}

static void cars_fit(void)
{
	const SavedCar* want = &g_cars.car[s_cr.slot];
	intptr_t body = veh_resolve(&s_cr.car);
	const VehicleCustomization* parts = car_parts(body);
	if (!parts || !want->model || car_model(body) != want->model) {
		s_cr.phase = 0;
		cars_say("the vehicle is gone", "", false);
		return;
	}
	if (s_cr.timer-- > 0) return;
	s_cr.timer = 0;
	if (s_cr.pass == 3) {
		cars_done(want, parts, s_cr.car);
		return;
	}
	/* First every part as it is; then what did not go on again with the old part taken off first. */
	int changes = 0;
	for (int looked = 0; s_cr.at < (int)want->count && looked < 40 && changes < 10; ++looked, ++s_cr.at) {
		SavedPart p = want->part[s_cr.at];
		uint32_t other;
		bool on = part_on(parts, p, &other);
		if (other && (s_cr.pass || on)) {
			if (!on) s_cr.old[s_cr.at] = other;
			veh_native_token(CR_REMOVE, s_cr.car, other);
			++changes;
		}
		if (!on) {
			veh_native_token(CR_FIT, s_cr.car, p.hash);
			++changes;
			++g_csLog[4 + s_cr.pass];
		}
	}
	if (s_cr.at < (int)want->count) return;
	if (!s_cr.pass) { /* a part of a kind the saved car did not have */
		uint32_t extra[32];
		int n = 0;
		for (uint32_t i = 0; i < parts->installed_count && n < 32; ++i) {
			SavedPart p = part_read(parts, i);
			bool known = !p.hash;
			for (uint32_t j = 0; j < want->count && !known; ++j) known = want->part[j].category == p.category;
			if (!known) extra[n++] = p.hash;
		}
		for (int i = 0; i < n; ++i) veh_native_token(CR_REMOVE, s_cr.car, extra[i]);
		g_csLog[3] = n;
	}
	++s_cr.pass;
	s_cr.at = 0;
	s_cr.timer = 20;
}

static void cars_begin(int slot, Entity car, int phase)
{
	memset(&s_cr, 0, sizeof s_cr);
	memset(g_csLog, 0, sizeof g_csLog);
	s_cr.slot = slot;
	s_cr.car = car;
	s_cr.phase = phase;
	s_cr.timer = 15;
	s_cr.hits = g_vsHits;
	s_cr.fails = g_vsFails;
}

static void cars_press(int press, int slot)
{
	static int sure;
	static uint32_t until;
	uint32_t now = (uint32_t)g_frame;
	Entity car = veh_player_car();
	intptr_t body = veh_resolve(&car);
	if (!s_crLoaded || s_crWait) {
		cars_say("busy with the drive, try again", "", false);
		return;
	}
	if (press == 5) {
		for (slot = 0; slot < SAVED_CARS && g_cars.car[slot].model; ++slot) {}
		if (slot == SAVED_CARS) {
			cars_say("all slots are full", "", false);
			return;
		}
		press = 3;
	}
	if ((uint32_t)slot >= SAVED_CARS) return;
	SavedCar* saved = &g_cars.car[slot];
	if (press != 3 && !saved->model) {
		cars_say("this slot is empty", "", false);
		return;
	}
	if ((press == 2 || press == 3) && !body) {
		cars_say("get in a vehicle first", "", false);
		return;
	}
	if (s_cr.phase) {
		cars_say("still working on a vehicle", "", false);
		return;
	}
	if ((press == 3 && saved->model) || press == 4) {
		if (sure != press * 16 + slot || now > until) {
			sure = press * 16 + slot;
			until = now + 150;
			cars_say("press again to ", press == 4 ? "delete" : "replace", true);
			return;
		}
	}
	sure = 0;
	switch (press) {
	case 1: {
		if (g_vsPhase || g_vsIdx >= 0) {
			cars_say("the spawner is busy", "", false);
			return;
		}
		cars_begin(slot, (Entity){{0, 0}}, 1);
		int row = -1;
		for (int i = 0; i < 327 && row < 0; ++i)
			if (((uint64_t)kVeh[i].u_00 | (uint64_t)kVeh[i].u_04 << 32) == saved->model) row = i;
		if (row >= 0)
			g_vsIdx = row;
		else
			g_vsReq = saved->model;
		text_append(g_csText, "spawning...");
		++g_rev;
		return;
	}
	case 2:
		if (car_model(body) != saved->model) {
			cars_say("that is another model", "", false);
			return;
		}
		cars_begin(slot, car, 2);
		text_append(g_csText, "fitting the parts...");
		++g_rev;
		return;
	case 3:
		if (!cars_save(car, saved)) {
			cars_say("its parts could not be read", "", false);
			return;
		}
		cars_write();
		return;
	case 4:
		memset(saved, 0, sizeof *saved);
		cars_write();
		return;
	}
}

static void cars_tick(void)
{
	cars_mail();
	int press = g_csReq;
	g_csReq = 0;
	if (press) cars_press(press, g_csSlot);
	if (s_cr.phase == 1) {
		if (g_vsHits != s_cr.hits) {
			s_cr.car = (Entity){{g_vsLast[0], g_vsLast[1]}};
			s_cr.phase = 2;
			s_cr.timer = 15;
		} else if (g_vsFails != s_cr.fails || ++s_cr.at > 1200) {
			s_cr.phase = 0;
			cars_say("it could not be spawned", "", false);
		}
		if (s_cr.phase == 2) s_cr.at = 0;
	} else if (s_cr.phase == 2)
		cars_fit();
}

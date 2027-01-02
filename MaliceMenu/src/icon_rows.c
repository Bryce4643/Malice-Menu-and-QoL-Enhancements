/* Which picture stands before a row that opens a page, as in 0.8's menu.  Found by the row's name, so it
 * survives the pages being renumbered by tools/build_pages.py. */
#include "malice.h"

#include <stddef.h>

static const struct IconFor {
	const char* label;
	int8_t icon;
} kIconFor[] = {
    /* main menu */
    {"Favorites", IC_favorites}, {"Self Menu", IC_heart}, {"Player Model Menu", IC_hanger}, {"Stats Menu", IC_money},
    {"Wanted Level Menu", IC_wanted}, {"Vehicle Menu", IC_car}, {"Teleport Menu", IC_pin}, {"Weapon Menu", IC_pistol},
    {"World Menu", IC_globe}, {"Object Spooner Menu", IC_cube}, {"Bodyguard Menu", IC_people},
    {"Animations Menu", IC_person_sit}, {"Particles Menu", IC_tornado}, {"Game Mods Menu", IC_trophy},
    {"Plugin Loader Menu", IC_plug}, {"Misc Menu", IC_eye}, {"Quality of Life", IC_sparkles},
    {"Settings Menu", IC_toolbox}, {"Debug Menu", IC_laptop}, {"Credits", IC_trophy},
    /* vehicle classes, and the vehicle menu */
    {"Super", IC_car}, {"Sports", IC_car}, {"Sports Classics", IC_car}, {"Muscle", IC_muscle}, {"Coupes", IC_car},
    {"Sedans", IC_car}, {"Compacts", IC_car}, {"SUVs", IC_car}, {"Pickups", IC_truck_front}, {"Off-Road", IC_offroad},
    {"Vans", IC_van}, {"Motorcycles", IC_motorbike}, {"Bicycles", IC_bicycle}, {"Boats", IC_boat},
    {"Helicopters", IC_helicopter}, {"Planes", IC_plane}, {"Emergency", IC_ambulance}, {"Military", IC_shield},
    {"Trucks", IC_truck_front}, {"Buses", IC_van}, {"Industrial", IC_truck_front}, {"Utility", IC_truck_front},
    {"Trailers", IC_truck_front}, {"Trains", IC_van},
    {"Spawn Vehicle", IC_car}, {"Save & load", IC_key}, {"Remove Entities", IC_cube}, {"Spawn Options Menu", IC_toolbox}, {"Garage Menu", IC_garage}, {"Handling", IC_road}, {"Spawn Options", IC_toolbox}, {"Saved Vehicles", IC_garage}, {"Personal vehicles", IC_garage},
    {"Paint", IC_spray}, {"Customize", IC_gear}, {"Speed and Handling", IC_road}, {"Nitrous", IC_bolt},
    {"Vehicle Controls", IC_key}, {"Driving", IC_gear_car}, {"Auto Drive", IC_road}, {"Protection", IC_truck_front},
    {"Extras", IC_plus}, {"Preview", IC_eye}, {"Care, Fuel and Keys", IC_key}, {"Doors & safes", IC_key},
    /* self and player */
    {"Health & body", IC_medkit}, {"Movement", IC_person_sit}, {"Movement & height", IC_person_sit},
    {"Stealth & invisibility", IC_eye}, {"Abilities", IC_bolt}, {"Consumables Menu", IC_food}, {"Food", IC_food},
    {"Drinks", IC_cup}, {"Medical & armor", IC_medkit}, {"Other items", IC_plus}, {"Gore", IC_drop},
    {"Model Changer", IC_people}, {"Outfit Menu", IC_hanger}, {"Saved Appearances", IC_favorites},
    {"Textures", IC_hanger}, {"Whole body", IC_people}, {"Zone 1 (body)", IC_spray}, {"Zone 2", IC_spray},
    {"Zone 3", IC_spray}, {"Zone 4 (trim)", IC_spray}, {"Zone 5", IC_spray}, {"Animated", IC_sparkles},
    /* weapons */
    {"Give weapon", IC_pistol}, {"Fun guns", IC_sparkles}, {"Gun modes and aim", IC_gear}, {"Bullets", IC_bolt},
    /* teleport, world */
    {"Places", IC_pin}, {"Secrets", IC_eye}, {"Teleport to vehicles", IC_car}, {"Blips", IC_pin}, {"Time Menu", IC_clock},
    {"Weather Menu", IC_cloud}, {"Water Menu", IC_drop}, {"Sky & Physics", IC_globe}, {"Fog & haze", IC_cloud},
    {"Traffic", IC_people}, {"Zombies", IC_people}, {"Chaos", IC_tornado}, {"ESP", IC_eye},
    {"Spawn Entity Into World", IC_cube}, {"Animations (play on bodyguards)", IC_person_sit},
    /* screen, sound, settings */
    {"View & Camera", IC_eye}, {"Camera & grading", IC_eye}, {"Display", IC_laptop}, {"HUD & map", IC_pin},
    {"Speedometer", IC_clock}, {"Effects Menu", IC_sparkles}, {"Screen Effects", IC_sparkles},
    {"Screen effects", IC_sparkles}, {"Images", IC_laptop}, {"Notifications", IC_laptop}, {"Sounds", IC_note},
    {"Malice Radio", IC_radio}, {"Keyboard and Mouse", IC_keyboard}, {"Change Keys", IC_keyboard},
    {"Quick Buttons", IC_bolt}, {"Header font", IC_keyboard}, {"Options font", IC_keyboard},
    {"Footer font", IC_keyboard}, {"Sub Menu", IC_gear},
};

/* -1 for a row without one.  A count after the name, " (7)", is not part of it. */
int row_icon(const MenuItem* item)
{
	if (item->type != 1 || !item->label) return -1;
	for (size_t i = 0; i < sizeof kIconFor / sizeof kIconFor[0]; ++i) {
		const char *a = item->label, *b = kIconFor[i].label;
		while (*b && *a == *b) ++a, ++b;
		if (!*b && (!*a || (a[0] == ' ' && a[1] == '(' && a[2] >= '0' && a[2] <= '9'))) return kIconFor[i].icon;
	}
	/* the long lists of categories and slots: one picture for all of them, by the page they open */
	switch (item->page) {
	case 9: return IC_laptop;      /* pictures */
	case 13: return IC_pin;        /* places */
	case 15: return IC_eye;        /* secrets */
	case 18: return IC_people;     /* models */
	case 49: return IC_pistol;
	case 51: return IC_person_sit; /* animations */
	case 55: return IC_cube;       /* objects */
	case 68: return IC_car;        /* saved vehicles */
	case 82: return IC_hanger;     /* saved appearances */
	}
	return IC_gear; /* every row that opens a page has one */
}

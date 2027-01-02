/* What is kept between runs besides the touchpad switches: favorites and the hotkeys' button combos.  GPL-3. */
#include <stdint.h>
#define FAVS 24
#define KEYS 6
typedef struct {
	uint32_t magic, favs;
	struct {
		uint16_t page, pad;
		uint32_t id;
	} fav[FAVS];
	struct {
		uint16_t choice, used;
		uint32_t mask;
	} key[KEYS]; /* choice: which of the menu's ten combos this stands in for */
	int32_t qol[12]; /* the last one is the remembered station's name hash, not a switch */
} Extra;
enum { Q_NO_OPENING, Q_HUD_CAR, Q_HOLSTER, Q_LOCK, Q_INDICATORS, Q_WAYPOINT, Q_INDOORS, Q_RADIO_OFF, Q_RADIO_KEEP, Q_STATION_SET, Q_STATION };
#define QOL_PAGE 254
#define RADIO_PAGE 253
#define EXTRA_MAGIC 0x3258454Du

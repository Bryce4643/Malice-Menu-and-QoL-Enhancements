#ifndef MALICE_FINDER_H
#define MALICE_FINDER_H

#include <stdbool.h>
#include <stdint.h>
#include "types.h"

#define PAGES 242
#define PAGE_SEARCH 71
#define PAGE_FAVORITES 72
#define FAVORITES 48
#define HOTKEYS 24
#define HITS 150

/* One row of the menu, wherever it is shown.  key: hash of its own (English) text. */
typedef struct RowRef {
	uint32_t key;
	uint8_t page, type;
	int16_t ctx; /* which list, on the pages that show several */
	int32_t index;
} RowRef;
_Static_assert(sizeof(RowRef) == 12, "row reference");
typedef struct Hotkey {
	RowRef row;
	uint32_t buttons;
} Hotkey;
/* Kept as it is in /data/malice/config/favorites.bin by the loader's helper (main.c, keep_serve). */
typedef struct MarkMail {
	uint32_t magic, version;
	volatile int32_t changed, loaded; /* menu: counts up; helper: 1 = the file was read or there is none */
	int32_t favorites, hotkeys;
	RowRef favorite[FAVORITES];
	Hotkey hotkey[HOTKEYS];
} MarkMail;
_Static_assert(sizeof(MarkMail) == 984, "the loader's MARKS_SIZE");
extern MarkMail g_marks;

int finder_items(int page);
int finder_item(int page, int index, MenuItem* item, char* label);
const char* page_name(int page);
bool row_favorite(int page, int index);
bool finder_can(int page, int index); /* can it be a favorite? */
uint32_t row_hotkey(const int32_t* value); /* the buttons, 0 = none */
uint32_t row_hotkey_at(int page, int index); /* the same for any row, buttons too */
bool finder_can_hotkey(int page, int index);
/* The buttons that open and close the menu.  Saved in the last hotkey place, which the count never reaches. */
uint32_t open_combo(void);
void open_ask(void);                 /* the Settings row: wait for new buttons */
const char* open_hello(void);        /* the "loaded" message, with these buttons */
extern volatile int32_t g_hkOpen;    /* the window is asking for the menu's own buttons */
char* buttons_text(char* out, uint32_t buttons);

/* pad.c */
typedef struct FinderPad {
	uint32_t now, pressed; /* held, new this time */
	bool usable;           /* no game screen in the way */
} FinderPad;
bool finder_pad(const FinderPad* pad, uint32_t* game); /* true: the menu itself gets nothing */
void finder_before(int page, int index); /* a row on our two pages is about to be used */

/* what finder_ui.c shows */
extern volatile int32_t g_kbOpen, g_kbKey;
extern char g_kbText[25];
enum { HK_OFF, HK_RELEASE, HK_LISTEN, HK_DONE };
extern volatile int32_t g_hkState, g_hkShown; /* shown: counts up with every change */
extern uint32_t g_hkHeld, g_hkOld;
extern char g_hkName[96], g_hkNote[96];
extern volatile int32_t g_toastN, g_toastOn; /* 0 off, 1 on, 2 only the text */
void finder_say(const char* text);
extern char g_toastText[96];
extern const char kKeys[41];
int64_t finder_ms(void);

void finder_init(void);
bool finder_star(void* movie, int row, bool on); /* true: the label has to make room */
void finder_draw(void* movie, bool visible);

#endif

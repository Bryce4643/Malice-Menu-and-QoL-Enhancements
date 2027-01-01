#ifndef MALICE_KEYBOARD_H
#define MALICE_KEYBOARD_H
#include <stdbool.h>
#include <stdint.h>

/* Reads USB keyboards and mice and writes their state into the menu (MaliceMenu/src/kbm.h). */
void keyboard_start(int pid, uint64_t mail, void (*log)(const char *));
void keyboard_want(bool on); /* off: the PS5 has them back */
void keyboard_stop(void);

/* apart from the rest for the PC test */
enum { KEY_MOUSE = 0xf0 };
struct kbm_mail {
	uint32_t beat, have;
	uint32_t keys[8];
	int32_t x, y, wheel;
};
struct kbm_state {
	struct kbm_mail mail;
	uint32_t held[4][8];    /* for each device */
	uint64_t pressed[256];  /* when, in nanoseconds: a short press stays long enough for the game to see it */
};
void state_keyboard(struct kbm_state *s, int device, const uint8_t *report, uint32_t size);
void state_mouse(struct kbm_state *s, int device, const uint8_t *report, uint32_t size);
void state_gone(struct kbm_state *s, int device);
void state_take(struct kbm_state *s, uint64_t now, struct kbm_mail *out);
#endif

#ifndef MALICE_KEYART_H
#define MALICE_KEYART_H
#include "layout.h"

/* A picture of a key or a mouse button, with its middle at 0, 0.  size: how high a key is.
 * key: a USB key number, KEY_MOUSE and up, or one of these. */
enum { KEYS_MOVE = 1, MOUSE_MOVE, KEYS_ARROWS };
void key_draw(void* movie, UiValue* graphics, unsigned key, double size);
void key_arrow(void* movie, UiValue* graphics); /* the mouse pointer, its tip at 0, 0 */
bool key_wide(unsigned key); /* wider than it is high */
const char* key_name(unsigned key);

/* tables/keys.c */
extern const int8_t kKeyLine[];
extern const uint16_t kKeyFirst[];
#endif

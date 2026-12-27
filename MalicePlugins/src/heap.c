/* A small heap: 16-byte headers with sizes both ways, free blocks in lists by size. */
#include "heap.h"
#include <string.h>

typedef struct Block {
	uint32_t size, before; /* whole block and the one below it; size bit 0: in use */
	uint64_t pad;
	struct Block *next, *prev;
} Block;
#define HEAD 16u
#define LEAST 32u
#define LISTS 28
static Block* s_free[LISTS];
static char *s_from, *s_to;
static size_t s_left;

static int list_of(uint32_t size)
{
	int l = 31 - __builtin_clz(size);
	return l < LISTS ? l : LISTS - 1;
}
static Block* above(Block* b)
{
	return (Block*)((char*)b + (b->size & ~1u));
}
static void put(Block* b)
{
	int l = list_of(b->size);
	b->prev = 0;
	b->next = s_free[l];
	if (b->next) b->next->prev = b;
	s_free[l] = b;
	s_left += b->size;
}
static void take(Block* b)
{
	if (b->prev) b->prev->next = b->next;
	else s_free[list_of(b->size)] = b->next;
	if (b->next) b->next->prev = b->prev;
	s_left -= b->size;
}
void heap_start(void* at, size_t bytes)
{
	memset(s_free, 0, sizeof s_free);
	s_left = 0;
	s_from = (char*)(((uintptr_t)at + 15) & ~(uintptr_t)15);
	uint32_t size = (uint32_t)(((char*)at + bytes - s_from) & ~(size_t)15) - HEAD;
	Block* b = (Block*)s_from;
	b->size = size;
	b->before = 0;
	Block* end = above(b); /* always in use, so nothing joins past it */
	end->size = 1;
	end->before = size;
	s_to = (char*)end;
	put(b);
}
void* heap_get(size_t n)
{
	if (!n || n > (size_t)(s_to - s_from)) return 0;
	uint32_t want = (uint32_t)((n + HEAD + 15) & ~(size_t)15);
	if (want < LEAST) want = LEAST;
	for (int l = list_of(want); l < LISTS; ++l)
		for (Block* b = s_free[l]; b; b = b->next) {
			if (b->size < want) continue;
			take(b);
			if (b->size - want >= LEAST) {
				uint32_t rest = b->size - want;
				b->size = want;
				Block* r = above(b);
				r->size = rest;
				r->before = want;
				above(r)->before = rest;
				put(r);
			}
			b->size |= 1;
			return (char*)b + HEAD;
		}
	return 0;
}
void heap_drop(void* p)
{
	if (!p) return;
	Block* b = (Block*)((char*)p - HEAD);
	b->size &= ~1u;
	Block* up = above(b);
	if (!(up->size & 1)) {
		take(up);
		b->size += up->size;
	}
	if (b->before) {
		Block* down = (Block*)((char*)b - b->before);
		if (!(down->size & 1)) {
			take(down);
			down->size += b->size;
			b = down;
		}
	}
	above(b)->before = b->size;
	put(b);
}
void* heap_resize(void* p, size_t old, size_t n)
{
	Block* b = (Block*)((char*)p - HEAD);
	if (n + HEAD <= (b->size & ~1u) && n * 2 >= old) return p;
	void* q = heap_get(n);
	if (!q) return n <= old ? p : 0; /* Lua counts on shrinking never failing */
	memcpy(q, p, old < n ? old : n);
	heap_drop(p);
	return q;
}
size_t heap_left(void)
{
	return s_left;
}
/* For the tests: every block's neighbours agree. */
bool heap_sound(void)
{
	size_t left = 0;
	uint32_t before = 0;
	for (Block* b = (Block*)s_from; (char*)b < s_to; b = above(b)) {
		if (b->before != before || (b->size & ~1u) < LEAST) return false;
		before = b->size & ~1u;
		if (!(b->size & 1)) left += b->size;
	}
	return left == s_left && ((Block*)s_to)->before == before;
}

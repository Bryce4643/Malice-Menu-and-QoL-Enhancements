/* A small heap: 8-byte headers with sizes both ways, free blocks in lists by size.  Lua makes some 20000 small blocks: those
 * of up to 128 bytes share pages of 2 KB and have no header of their own. */
#include "heap.h"
#include <string.h>

typedef struct Block {
	uint32_t size, before; /* whole block and the one below it; size bit 0: in use */
	struct Block *next, *prev;
} Block;
#define HEAD 8u
#define LEAST 24u
#define LISTS 28
#define BIG 4096u /* these are cut from the other end: files come and go, and must not leave small pieces between themselves */
static Block* s_free[LISTS];
static char *s_from, *s_to;
static size_t s_left;
static size_t s_failed;
#define PAGE 2048u
#define SMALL 128u
#define PAGES 2048u /* of a heap of 4 MB; beyond that there are only ordinary blocks */
typedef struct Page { /* at a multiple of its size, the header of its block just before it */
	struct Page *next, *prev; /* of those with the same size and room */
	uint16_t size, used, free, fresh; /* free: the first place given back, 0 none; fresh: the first one never used */
} Page;
static Page* s_page[SMALL / 8 + 1];
static uint32_t s_isPage[PAGES / 32];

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
	memset(s_page, 0, sizeof s_page);
	memset(s_isPage, 0, sizeof s_isPage);
	s_from = (char*)(((uintptr_t)at + 7) & ~(uintptr_t)7);
	uint32_t size = (uint32_t)(((char*)at + bytes - s_from) & ~(size_t)7) - HEAD;
	Block* b = (Block*)s_from;
	b->size = size;
	b->before = 0;
	Block* end = above(b); /* always in use, so nothing joins past it */
	end->size = 1;
	end->before = size;
	s_to = (char*)end;
	put(b);
}
/* which page of the heap this address is in */
static uint32_t page_of(const void* p)
{
	return (uint32_t)(((uintptr_t)p / PAGE) - ((uintptr_t)s_from / PAGE));
}
static bool in_page(const void* p)
{
	uint32_t i = page_of(p);
	return i < PAGES && s_isPage[i / 32] >> (i % 32) & 1;
}
static void page_link(Page* g)
{
	g->prev = 0;
	g->next = s_page[g->size / 8];
	if (g->next) g->next->prev = g;
	s_page[g->size / 8] = g;
}
static void page_unlink(Page* g)
{
	if (g->prev) g->prev->next = g->next;
	else s_page[g->size / 8] = g->next;
	if (g->next) g->next->prev = g->prev;
}
static Page* page_make(uint16_t size)
{
	for (int l = list_of(PAGE); l < LISTS; ++l)
		for (Block* b = s_free[l]; b; b = b->next) {
			uintptr_t at = ((uintptr_t)b + HEAD + PAGE - 1) & ~(uintptr_t)(PAGE - 1);
			if (at - HEAD != (uintptr_t)b && at - HEAD - (uintptr_t)b < LEAST) at += PAGE;
			uint32_t front = (uint32_t)(at - HEAD - (uintptr_t)b);
			if (front + PAGE > b->size || page_of((void*)at) >= PAGES) continue;
			uint32_t back = b->size - front - PAGE;
			take(b);
			Block* mine = (Block*)(at - HEAD);
			if (front) {
				b->size = front;
				mine->before = front;
				put(b);
			}
			mine->size = PAGE + (back < LEAST ? back : 0);
			Block* r = above(mine);
			r->before = mine->size;
			if (back >= LEAST) {
				r->size = back;
				above(r)->before = back;
				put(r);
			}
			mine->size |= 1;
			Page* g = (Page*)at;
			g->size = size;
			g->used = g->free = 0;
			g->fresh = sizeof(Page);
			s_isPage[page_of(g) / 32] |= 1u << (page_of(g) % 32);
			page_link(g);
			return g;
		}
	return 0;
}
static bool page_full(const Page* g)
{
	return !g->free && g->fresh + g->size > PAGE - HEAD;
}
static void* small_get(size_t n)
{
	uint16_t size = (uint16_t)((n + 7) & ~(size_t)7);
	Page* g = s_page[size / 8];
	if (!g && !(g = page_make(size))) return 0;
	char* p = (char*)g + (g->free ? g->free : g->fresh);
	if (g->free) memcpy(&g->free, p, 2);
	else g->fresh += size;
	++g->used;
	if (page_full(g)) page_unlink(g);
	return p;
}
static void drop_block(void* p);
static void small_drop(void* p)
{
	Page* g = (Page*)((uintptr_t)p & ~(uintptr_t)(PAGE - 1));
	bool full = page_full(g);
	memcpy(p, &g->free, 2);
	g->free = (uint16_t)((char*)p - (char*)g);
	if (--g->used) {
		if (full) page_link(g);
		return;
	}
	if (!full) page_unlink(g);
	s_isPage[page_of(g) / 32] &= ~(1u << (page_of(g) % 32));
	drop_block(g);
}
void* heap_get(size_t n)
{
	if (!n || n > (size_t)(s_to - s_from)) return 0;
	if (n <= SMALL) {
		void* p = small_get(n);
		if (p) return p;
	}
	uint32_t want = (uint32_t)((n + HEAD + 7) & ~(size_t)7);
	if (want < LEAST) want = LEAST;
	for (int l = list_of(want); l < LISTS; ++l)
		for (Block* b = s_free[l]; b; b = b->next) {
			if (b->size < want) continue;
			take(b);
			if (b->size - want >= LEAST) {
				uint32_t rest = b->size - want;
				if (want >= BIG) {
					b->size = rest;
					Block* r = above(b);
					r->size = want;
					r->before = rest;
					above(r)->before = want;
					put(b);
					b = r;
				} else {
					b->size = want;
					Block* r = above(b);
					r->size = rest;
					r->before = want;
					above(r)->before = rest;
					put(r);
				}
			}
			b->size |= 1;
			return (char*)b + HEAD;
		}
	s_failed = n;
	return 0;
}
void heap_drop(void* p)
{
	if (!p) return;
	if (in_page(p)) small_drop(p);
	else drop_block(p);
}
static void drop_block(void* p)
{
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
	size_t room = in_page(p) ? ((Page*)((uintptr_t)p & ~(uintptr_t)(PAGE - 1)))->size : (((Block*)((char*)p - HEAD))->size & ~1u) - HEAD;
	if (n <= room && n * 2 >= old) return p;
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
	for (uint32_t size = 8; size <= SMALL; size += 8)
		for (Page* g = s_page[size / 8]; g; g = g->next) {
			uint32_t n = 0;
			if (!in_page(g) || g->size != size || !g->used || page_full(g)) return false;
			for (uint16_t at = g->free; at; memcpy(&at, (char*)g + at, 2))
				if (at < sizeof(Page) || at >= g->fresh || (at - sizeof(Page)) % size || ++n > PAGE / 8) return false;
			if (g->used + n != (g->fresh - sizeof(Page)) / size) return false;
		}
	return left == s_left && ((Block*)s_to)->before == before;
}
/* For the tests: the last size that did not fit. */
size_t heap_failed(void)
{
	return s_failed;
}
/* For the tests: the biggest piece that is free. */
size_t heap_biggest(void)
{
	size_t most = 0;
	for (Block* b = (Block*)s_from; (char*)b < s_to; b = above(b))
		if (!(b->size & 1) && b->size > most) most = b->size;
	return most;
}

#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
void heap_start(void* at, size_t bytes);
void* heap_get(size_t n);
void heap_drop(void* p);
size_t heap_failed(void);
void* heap_resize(void* p, size_t old, size_t n);
size_t heap_left(void);
size_t heap_biggest(void);
bool heap_sound(void);
